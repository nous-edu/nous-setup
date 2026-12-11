#!/usr/bin/env bash
# Crea toda la infraestructura de Nous en Azure y conecta los repos de GitHub para el despliegue.
# Idempotente en lo posible: los "create" de Azure CLI no fallan si el recurso ya existe con la misma config.
# Documentación: nous-docs/09-despliegue.md
set -euo pipefail
cd "$(dirname "$0")"
[[ -f provision.env ]] || { echo "Falta provision.env (copia provision.env.example)"; exit 1; }
# shellcheck source=/dev/null
source provision.env
[[ -n "$PG_ADMIN_PASSWORD" ]] || { echo "Define PG_ADMIN_PASSWORD en provision.env"; exit 1; }

log() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
az account show >/dev/null || { echo "Ejecuta: az login"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Ejecuta: gh auth login"; exit 1; }

RG="rg-nous"
PLAN_STG="asp-nous-stg"; PLAN_PROD="asp-nous-prod"
PG="psql-nous-$SUFFIX"
ST="stnous$SUFFIX"
APPI="appi-nous"
rand() { openssl rand -base64 64 | tr -d '\n/+=' | cut -c1-64; }

# Servicios: nombre corto | repo | runtime
SERVICES=(
  "api|nous-api-core|$RUNTIME_DOTNET"
  "recommender|nous-recommender|$RUNTIME_JAVA"
  "notifications|nous-notifications|$RUNTIME_NODE"
  "web|nous-web|$RUNTIME_NODE"
)
app_name() { echo "app-nous-$1-$2-$SUFFIX"; }          # $1=servicio $2=stg|prod
url() { echo "https://$(app_name "$1" "$2").azurewebsites.net"; }

log "Grupo de recursos y planes"
az group create -n "$RG" -l "$LOCATION" -o none
az appservice plan create -g "$RG" -n "$PLAN_STG"  --is-linux --sku F1 -o none
az appservice plan create -g "$RG" -n "$PLAN_PROD" --is-linux --sku B1 -o none

log "PostgreSQL Flexible Server (puede tardar ~5 minutos)"
if ! az postgres flexible-server show -g "$RG" -n "$PG" -o none 2>/dev/null; then
  az postgres flexible-server create -g "$RG" -n "$PG" -l "$LOCATION" \
    --tier Burstable --sku-name Standard_B1ms --storage-size 32 --version "$PG_VERSION" \
    --admin-user "$PG_ADMIN_USER" --admin-password "$PG_ADMIN_PASSWORD" \
    --public-access 0.0.0.0 --yes -o none
fi
for db in nous_stg nous_prod; do
  az postgres flexible-server db create -g "$RG" -s "$PG" -d "$db" -o none
done
PG_HOST="$PG.postgres.database.azure.com"

log "Storage Account para imágenes"
az storage account create -g "$RG" -n "$ST" -l "$LOCATION" --sku Standard_LRS \
  --kind StorageV2 --allow-blob-public-access true -o none
ST_CONN=$(az storage account show-connection-string -g "$RG" -n "$ST" --query connectionString -o tsv)
for c in images-stg images-prod; do
  az storage container create --name "$c" --public-access blob --connection-string "$ST_CONN" -o none
done

log "Application Insights"
az extension add --name application-insights --upgrade -o none 2>/dev/null || true
az monitor app-insights component create -g "$RG" -a "$APPI" -l "$LOCATION" -o none 2>/dev/null || true
APPI_CONN=$(az monitor app-insights component show -g "$RG" -a "$APPI" --query connectionString -o tsv 2>/dev/null || echo "")

for env in stg prod; do
  log "Web Apps de $env"
  plan=$([[ $env == stg ]] && echo "$PLAN_STG" || echo "$PLAN_PROD")
  db=$([[ $env == stg ]] && echo nous_stg || echo nous_prod)
  container=$([[ $env == stg ]] && echo images-stg || echo images-prod)
  JWT_SECRET=$(rand); INTERNAL_API_KEY=$(rand)

  for s in "${SERVICES[@]}"; do
    IFS='|' read -r svc repo runtime <<< "$s"
    name=$(app_name "$svc" "$env")
    az webapp create -g "$RG" -p "$plan" -n "$name" --runtime "$runtime" -o none
    # Permite el despliegue con publish profile desde GitHub Actions
    az resource update -g "$RG" --name scm --namespace Microsoft.Web \
      --resource-type basicPublishingCredentialsPolicies --parent "sites/$name" \
      --set properties.allow=true -o none
  done

  common=(JWT_ISSUER=nous-api-core "WEB_URL=$(url web $env)" "APPLICATIONINSIGHTS_CONNECTION_STRING=$APPI_CONN")

  az webapp config appsettings set -g "$RG" -n "$(app_name api $env)" -o none --settings "${common[@]}" \
    "JWT_SECRET=$JWT_SECRET" "INTERNAL_API_KEY=$INTERNAL_API_KEY" \
    "NOTIFICATIONS_URL=$(url notifications $env)" \
    "ASPNETCORE_ENVIRONMENT=$([[ $env == stg ]] && echo Staging || echo Production)" \
    "ConnectionStrings__Default=Host=$PG_HOST;Database=$db;Username=$PG_ADMIN_USER;Password=$PG_ADMIN_PASSWORD;Ssl Mode=Require;Search Path=core"

  az webapp config appsettings set -g "$RG" -n "$(app_name recommender $env)" -o none --settings "${common[@]}" \
    "JWT_SECRET=$JWT_SECRET" "CORE_API_URL=$(url api $env)" SERVER_PORT=80 \
    "SPRING_DATASOURCE_URL=jdbc:postgresql://$PG_HOST:5432/$db?sslmode=require&currentSchema=recommender" \
    "SPRING_DATASOURCE_USERNAME=$PG_ADMIN_USER" "SPRING_DATASOURCE_PASSWORD=$PG_ADMIN_PASSWORD"

  az webapp config appsettings set -g "$RG" -n "$(app_name notifications $env)" -o none --settings "${common[@]}" \
    "JWT_SECRET=$JWT_SECRET" "INTERNAL_API_KEY=$INTERNAL_API_KEY" \
    "AZURE_STORAGE_CONNECTION_STRING=$ST_CONN" "AZURE_STORAGE_CONTAINER=$container" \
    "RESEND_API_KEY=$RESEND_API_KEY" "MAIL_FROM=$MAIL_FROM" SCM_DO_BUILD_DURING_DEPLOYMENT=false
  az webapp config set -g "$RG" -n "$(app_name notifications $env)" --startup-file "node dist/index.js" -o none

  az webapp config appsettings set -g "$RG" -n "$(app_name web $env)" -o none \
    --settings SCM_DO_BUILD_DURING_DEPLOYMENT=false "APPLICATIONINSIGHTS_CONNECTION_STRING=$APPI_CONN"
  az webapp config set -g "$RG" -n "$(app_name web $env)" --startup-file "node server.js" -o none

  log "Conectando GitHub ($env)"
  suffix=$([[ $env == stg ]] && echo STAGING || echo PROD)
  for s in "${SERVICES[@]}"; do
    IFS='|' read -r svc repo _ <<< "$s"
    name=$(app_name "$svc" "$env")
    az webapp deployment list-publishing-profiles -g "$RG" -n "$name" --xml \
      | gh secret set "AZURE_PUBLISH_PROFILE_$suffix" -R "$ORG/$repo"
    gh variable set "AZURE_APP_NAME_$suffix" -R "$ORG/$repo" --body "$name"
  done
  gh variable set "NEXT_PUBLIC_API_URL_$suffix"           -R "$ORG/nous-web" --body "$(url api $env)"
  gh variable set "NEXT_PUBLIC_RECOMMENDER_URL_$suffix"   -R "$ORG/nous-web" --body "$(url recommender $env)"
  gh variable set "NEXT_PUBLIC_NOTIFICATIONS_URL_$suffix" -R "$ORG/nous-web" --body "$(url notifications $env)"
done

log "Listo. URLs:"
for env in stg prod; do for s in "${SERVICES[@]}"; do IFS='|' read -r svc _ _ <<< "$s"; echo "  $env  $svc  $(url "$svc" "$env")"; done; done
echo
echo "Anota estas URLs en nous-docs/09-despliegue.md (sección 8)."
echo "Para conectarte a PostgreSQL desde tu PC:"
echo "  az postgres flexible-server firewall-rule create -g $RG -n $PG -r mi-ip --start-ip-address <TU_IP> --end-ip-address <TU_IP>"
