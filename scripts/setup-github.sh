#!/usr/bin/env bash
# Monta la organización de GitHub del proyecto Nous:
#   equipos, repositorios privados con contenido inicial, ramas main/develop,
#   permisos, etiquetas, milestones (sprints), tablero de GitHub Projects y backlog inicial.
#
# Es idempotente: si algo ya existe, lo salta. Se puede volver a ejecutar sin problema.
#
# Uso:  ./scripts/setup-github.sh
# Requisitos:
#   - gh auth login -s admin:org,project,workflow,repo
#   - La organización ya creada desde la web y su nombre en config/org.env
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=/dev/null
source "$ROOT/config/org.env"

log()  { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
ok()   { printf '   \033[32m✔\033[0m %s\n' "$*"; }
warn() { printf '   \033[33m[!]\033[0m %s\n' "$*"; }
die()  { printf '\033[31m[x] %s\033[0m\n' "$*" >&2; exit 1; }

REPOS=(.github-private nous-docs nous-infra nous-api-core nous-web nous-notifications nous-recommender)
CODE_REPOS=(nous-docs nous-infra nous-api-core nous-web nous-notifications nous-recommender)

declare -A DESC=(
  [.github-private]="Perfil interno de la organización (solo visible para miembros)"
  [nous-docs]="Documentación central: visión, arquitectura, roles, flujo de trabajo, despliegue y ADRs"
  [nous-infra]="Entorno local con Docker Compose y creación de la infraestructura en Azure"
  [nous-api-core]="API principal en ASP.NET Core: autenticación, universidades, carreras y programas"
  [nous-web]="Frontend en Next.js: portal del estudiante, portal de universidades y panel admin"
  [nous-notifications]="Servicio Node.js: subida de imágenes y correos transaccionales"
  [nous-recommender]="Servicio Java/Spring Boot: test vocacional y recomendación de carreras"
)

TEAMS=(maintainers dotnet node java)
declare -A TEAM_DESC=(
  [maintainers]="Líderes técnicos: administran repos, releases y despliegues"
  [dotnet]="Equipo C# / .NET (nous-api-core)"
  [node]="Equipo Node.js (nous-web, nous-notifications)"
  [java]="Equipo Java (nous-recommender)"
)

SPRINTS=(
  "Sprint 0 - Setup y fundamentos|Organización, scaffolding de cada repo, entorno local, wireframes"
  "Sprint 1 - Autenticación y modelo de datos|Login/registro con roles, modelo de datos, diseño del test"
  "Sprint 2 - Catálogo y búsqueda|Buscar carreras, filtrar programas, ver detalle"
  "Sprint 3 - Portal de universidades|Perfil y programas de cada universidad, panel admin, favoritos"
  "Sprint 4 - Test vocacional y notificaciones|Test, recomendaciones, solicitudes de información, correos"
  "Sprint 5 - Despliegue, QA y demo|Producción, pruebas, pulido y presentación final"
)

LABELS=(
  "feature|0E8A16|Nueva funcionalidad"
  "bug|D73A4A|Algo no funciona como debería"
  "tarea|1D76DB|Trabajo técnico: setup, refactor, configuración"
  "docs|0075CA|Documentación"
  "devops|5319E7|CI/CD, despliegue, infraestructura"
  "propuesta|FBCA04|Idea nueva: se discute antes de implementarla"
  "spike|C5DEF5|Investigación con tiempo limitado"
  "bloqueado|B60205|No se puede avanzar: depende de otra cosa"
  "prioridad:alta|D93F0B|Hacer primero"
  "prioridad:media|E4E669|Importante pero no urgente"
  "prioridad:baja|C2E0C6|Si sobra tiempo"
  "good first issue|7057FF|Buena para empezar"
)
DEFAULT_LABELS_TO_DELETE=(documentation duplicate enhancement "help wanted" invalid question wontfix)

# ---------------------------------------------------------------------------
check_prereqs() {
  log "Verificando requisitos"
  [[ -z "${ORG:-}" || "$ORG" == CAMBIAR* ]] && die "Edita config/org.env y pon el nombre de tu organización."
  gh auth status >/dev/null 2>&1 || die "No hay sesión en GitHub CLI. Ejecuta: gh auth login -s admin:org,project,workflow,repo"
  local scopes; scopes=$(gh auth status 2>&1 | grep -i 'scopes' || true)
  for s in admin:org project workflow repo; do
    [[ "$scopes" == *"'$s'"* ]] || die "Al token le falta el permiso '$s'. Ejecuta: gh auth refresh -s admin:org,project,workflow,repo"
  done
  gh api "orgs/$ORG" >/dev/null 2>&1 || die "La organización '$ORG' no existe o no eres owner. Créala en https://github.com/account/organizations/new"
  gh auth setup-git >/dev/null
  ok "Sesión: $(gh api user --jq .login) · Organización: $ORG"
}

configure_org() {
  log "Configurando la organización"
  gh api -X PATCH "orgs/$ORG" \
    -f default_repository_permission=read \
    -F members_can_create_repositories=false >/dev/null \
    && ok "Permiso base: lectura; solo los owners crean repos" || warn "No se pudo cambiar la configuración base de la org"
}

create_teams() {
  log "Creando equipos"
  for t in "${TEAMS[@]}"; do
    if gh api "orgs/$ORG/teams/$t" >/dev/null 2>&1; then ok "$t (ya existía)"; continue; fi
    gh api -X POST "orgs/$ORG/teams" -f name="$t" -f description="${TEAM_DESC[$t]}" -f privacy=closed >/dev/null
    ok "$t"
  done
}

push_initial_content() {
  local r="$1" tmp
  tmp=$(mktemp -d)
  cp -a "$ROOT/repos/$r/." "$tmp/"
  # Plantillas compartidas (issues, PR, CONTRIBUTING, .editorconfig) sin pisar las propias del repo
  [[ "$r" != ".github-private" ]] && cp -a --update=none "$ROOT/_shared/." "$tmp/"
  grep -rlI '__ORG__' "$tmp" | xargs -r sed -i "s/__ORG__/$ORG/g"
  (
    cd "$tmp"
    git init -q -b main
    git add -A
    git commit -q -m "chore: estructura inicial del repositorio"
    git remote add origin "https://github.com/$ORG/$r.git"
    git push -q -u origin main
    git push -q origin main:develop
  )
  rm -rf "$tmp"
}

create_repos() {
  log "Creando repositorios privados"
  for r in "${REPOS[@]}"; do
    if gh repo view "$ORG/$r" >/dev/null 2>&1; then
      ok "$r (ya existía)"
    else
      gh repo create "$ORG/$r" --private --description "${DESC[$r]}" >/dev/null
      ok "$r creado"
    fi
    local nbranches; nbranches=$(gh api "repos/$ORG/$r/branches" --jq 'length' 2>/dev/null || echo 0)
    if [[ "$nbranches" == "0" ]]; then
      push_initial_content "$r"
      ok "$r: contenido inicial subido (main + develop)"
    fi
    if [[ "$r" != ".github-private" ]]; then
      gh repo edit "$ORG/$r" --default-branch develop --delete-branch-on-merge \
        --enable-squash-merge --enable-merge-commit --enable-rebase-merge=false >/dev/null
    fi
  done
  gh repo edit "$ORG/nous-docs" --enable-discussions >/dev/null && ok "Discussions activado en nous-docs (para proponer ideas)"
}

set_team_permissions() {
  log "Asignando permisos de equipos a repositorios"
  for r in "${REPOS[@]}"; do
    gh api -X PUT "orgs/$ORG/teams/maintainers/repos/$ORG/$r" -f permission=admin >/dev/null
    for t in dotnet node java; do
      # Todos pueden escribir en todos (revisiones cruzadas); CODEOWNERS define quién es dueño de cada repo
      gh api -X PUT "orgs/$ORG/teams/$t/repos/$ORG/$r" -f permission=push >/dev/null
    done
  done
  ok "maintainers=admin, dotnet/node/java=write en todos los repos"
}

add_members() {
  log "Invitando integrantes (config/members.csv)"
  local count=0
  while IFS=, read -r -u 3 user team; do
    user="${user// /}"; team="${team// /}"
    [[ -z "$user" || "$user" == \#* ]] && continue
    if gh api -X PUT "orgs/$ORG/teams/$team/memberships/$user" -f role=member >/dev/null 2>&1; then
      ok "$user → $team"; count=$((count+1))
    else
      warn "No se pudo agregar $user a $team (¿usuario correcto?)"
    fi
  done 3< "$ROOT/config/members.csv"
  [[ $count -eq 0 ]] && warn "members.csv no tiene integrantes activos. Complétalo y vuelve a ejecutar el script."
  return 0
}

create_labels_and_milestones() {
  log "Creando etiquetas y milestones (sprints)"
  for r in "${CODE_REPOS[@]}"; do
    for l in "${DEFAULT_LABELS_TO_DELETE[@]}"; do gh label delete "$l" -R "$ORG/$r" --yes >/dev/null 2>&1 || true; done
    for entry in "${LABELS[@]}"; do
      IFS='|' read -r name color desc <<< "$entry"
      gh label create "$name" -R "$ORG/$r" --color "$color" --description "$desc" --force >/dev/null
    done
    local existing; existing=$(gh api "repos/$ORG/$r/milestones?state=all&per_page=100" --jq '.[].title')
    for entry in "${SPRINTS[@]}"; do
      IFS='|' read -r title desc <<< "$entry"
      grep -Fxq "$title" <<< "$existing" && continue
      gh api -X POST "repos/$ORG/$r/milestones" -f title="$title" -f description="$desc" >/dev/null
    done
    ok "$r"
  done
}

PROJECT_NUM=""
create_project() {
  log "Creando tablero en GitHub Projects"
  PROJECT_NUM=$(gh project list --owner "$ORG" --limit 100 --format json \
    --jq ".projects[] | select(.title==\"$PROJECT_TITLE\") | .number" | head -1)
  if [[ -z "$PROJECT_NUM" ]]; then
    PROJECT_NUM=$(gh project create --owner "$ORG" --title "$PROJECT_TITLE" --format json --jq .number)
    ok "Proyecto #$PROJECT_NUM creado"

    # Columnas del tablero (campo Status). Si la API no lo permite, se hace a mano (ver docs).
    local status_id
    status_id=$(gh project field-list "$PROJECT_NUM" --owner "$ORG" --format json --jq '.fields[] | select(.name=="Status") | .id')
    if gh api graphql -f fid="$status_id" -f query='
      mutation($fid: ID!) {
        updateProjectV2Field(input: {fieldId: $fid, singleSelectOptions: [
          {name: "Backlog",     color: GRAY,   description: "Ideas y tareas aún sin priorizar"},
          {name: "Por hacer",   color: BLUE,   description: "Priorizado para el sprint actual"},
          {name: "En progreso", color: YELLOW, description: "Alguien está trabajando en esto"},
          {name: "En revisión", color: PURPLE, description: "Pull request abierto esperando revisión"},
          {name: "Hecho",       color: GREEN,  description: "Mergeado en develop y cumple la Definición de Hecho"}
        ]}) { projectV2Field { ... on ProjectV2SingleSelectField { id } } }
      }' >/dev/null 2>&1; then
      ok "Columnas: Backlog · Por hacer · En progreso · En revisión · Hecho"
    else
      warn "No se pudieron renombrar las columnas por API. Hazlo a mano: ver nous-docs/05-flujo-de-trabajo.md"
    fi
    gh project field-create "$PROJECT_NUM" --owner "$ORG" --name "Estimación" --data-type NUMBER >/dev/null \
      && ok "Campo 'Estimación' (puntos)"
  else
    ok "Proyecto #$PROJECT_NUM (ya existía)"
  fi

  gh project edit "$PROJECT_NUM" --owner "$ORG" \
    --description "Tablero Kanban del proyecto Nous (orientación vocacional)" \
    --readme "Flujo: Backlog → Por hacer → En progreso → En revisión → Hecho. Reglas completas en el repo nous-docs (05-flujo-de-trabajo.md)." >/dev/null || true

  for r in "${CODE_REPOS[@]}"; do
    gh project link "$PROJECT_NUM" --owner "$ORG" --repo "$r" >/dev/null 2>&1 || true
  done
  ok "Repositorios vinculados al proyecto"
}

create_backlog() {
  log "Creando backlog inicial (scripts/backlog.txt)"
  local created=0
  while IFS='|' read -r -u 3 repo milestone labels title body; do
    [[ -z "$repo" || "$repo" == \#* ]] && continue
    local url
    url=$(gh issue list -R "$ORG/$repo" --state all --limit 200 --json title,url \
      --jq ".[] | select(.title==\"$title\") | .url" | head -1)
    if [[ -z "$url" ]]; then
      url=$(gh issue create -R "$ORG/$repo" --title "$title" --body "$(printf '%b' "$body")" \
        --label "$labels" --milestone "$milestone")
      created=$((created+1))
      sleep 1   # evita el límite secundario de GitHub al crear contenido
    fi
    gh project item-add "$PROJECT_NUM" --owner "$ORG" --url "$url" >/dev/null 2>&1 || true
  done 3< "$ROOT/scripts/backlog.txt"
  ok "$created issues nuevos creados y agregados al tablero"
}

assign_issues() {
  log "Asignando responsables (scripts/asignaciones.txt)"
  local ok_count=0 pending=0
  while IFS='|' read -r -u 3 repo title users; do
    [[ -z "$repo" || "$repo" == \#* ]] && continue
    local num
    num=$(gh issue list -R "$ORG/$repo" --state all --limit 200 --json number,title \
      --jq ".[] | select(.title==\"$title\") | .number" | head -1)
    [[ -z "$num" ]] && { warn "No existe el issue: $repo / $title"; continue; }
    IFS=',' read -r -a list <<< "$users"
    for u in "${list[@]}"; do
      gh issue edit "$num" -R "$ORG/$repo" --add-assignee "$u" >/dev/null 2>&1 || true
      # GitHub ignora en silencio a quien aún no aceptó la invitación: se verifica
      if gh issue view "$num" -R "$ORG/$repo" --json assignees --jq '.assignees[].login' | grep -qx "$u"; then ok_count=$((ok_count+1))
      else pending=$((pending+1)); warn "$u aún no puede recibir issues en $repo#$num (¿aceptó la invitación?)"; fi
    done
  done 3< "$ROOT/scripts/asignaciones.txt"
  ok "$ok_count asignaciones aplicadas, $pending pendientes"
}

protect_branches() {
  log "Protegiendo ramas main y develop"
  for r in "${CODE_REPOS[@]}"; do
    for b in main develop; do
      if ! gh api -X PUT "repos/$ORG/$r/branches/$b/protection" --input - >/dev/null 2>&1 <<'JSON'
{"required_status_checks": null, "enforce_admins": false,
 "required_pull_request_reviews": {"required_approving_review_count": 1, "dismiss_stale_reviews": true},
 "restrictions": null, "allow_force_pushes": false, "allow_deletions": false}
JSON
      then
        warn "El plan Free no permite proteger ramas en repos privados."
        warn "Solicita GitHub Team gratis con GitHub Education y vuelve a ejecutar el script (ver nous-docs/06-herramientas.md)."
        return 0
      fi
    done
  done
  ok "main y develop requieren PR con 1 aprobación"
}

main() {
  check_prereqs
  configure_org
  create_teams
  create_repos
  set_team_permissions
  add_members
  create_labels_and_milestones
  create_project
  create_backlog
  assign_issues
  protect_branches
  log "Listo"
  echo "   Organización: https://github.com/$ORG"
  echo "   Tablero:      https://github.com/orgs/$ORG/projects/$PROJECT_NUM"
  echo "   Docs:         https://github.com/$ORG/nous-docs"
}

main "$@"
