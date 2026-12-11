# nous-infra

Entorno local con Docker Compose y creación de la infraestructura en **Azure** del proyecto **Nous**.

- Guía completa: [nous-docs/08-entorno-local.md](https://github.com/__ORG__/nous-docs/blob/develop/08-entorno-local.md)
- Despliegue: [nous-docs/09-despliegue.md](https://github.com/__ORG__/nous-docs/blob/develop/09-despliegue.md)

```bash
cp .env.example .env
docker compose up -d postgres azurite         # solo dependencias (PostgreSQL + emulador de Blob)
docker compose --profile all up -d --build    # todo el sistema
docker compose down                           # detener (agrega -v para borrar los datos)
```

| Archivo | Qué es |
|---------|--------|
| `docker-compose.yml` | PostgreSQL + los 4 servicios |
| `.env.example` | Variables necesarias (copiar a `.env`) |
| `db/init/` | Scripts que corren al crear la base (esquemas por servicio) |
| `azure/provision.sh` | Crea todo en Azure (App Service, PostgreSQL, Blob, Application Insights) y conecta GitHub |
| `azure/provision.env.example` | Parámetros del script (copiar a `provision.env`, que no se sube) |

## Crear la infraestructura en Azure
```bash
az login && gh auth login
cd azure && cp provision.env.example provision.env   # completar
./provision.sh
```
Detalle: [09-despliegue.md](https://github.com/__ORG__/nous-docs/blob/develop/09-despliegue.md).

**Responsable:** @leonardo-200224 (LP, maintainers)
