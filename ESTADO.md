# Estado del proyecto Nous (actualizado: 10 de diciembre de 2026)

Este documento sirve para retomar la administración del proyecto desde cualquier PC.

## Cómo retomar en otro PC

```bash
# 1. Instalar GitHub CLI (https://cli.github.com) e iniciar sesión con los permisos de administración
gh auth login -s admin:org,project,workflow,repo

# 2. Clonar este repo (kit de administración)
gh repo clone nous-edu/nous-setup
cd nous-setup

# 3. Clonar todos los repos del proyecto en una carpeta aparte para trabajar
mkdir -p ../nous && cd ../nous
for r in nous-docs nous-infra nous-api-core nous-web nous-notifications nous-recommender; do
  gh repo clone nous-edu/$r -- -b develop
done
```

Para ejecutar una sola parte del script (por ejemplo, volver a aplicar asignaciones):

```bash
bash -c 'source <(sed -e "s/^main \"\$@\"$//" -e "s#^ROOT=.*#ROOT=$PWD#" scripts/setup-github.sh); assign_issues'
```

## Qué existe en GitHub

| Elemento | Detalle |
|---|---|
| Organización | `nous-edu` (antes `rumbo-edu`), nombre visible "Nous", plan Free |
| Repos (privados) | `.github-private` (perfil interno), `nous-docs`, `nous-infra`, `nous-api-core` (C#), `nous-web` (Next.js), `nous-notifications` (Node), `nous-recommender` (Java), `nous-setup` (este kit) |
| Ramas | `develop` por defecto (integración), `main` = producción. PRs con squash a `develop`; releases `develop` → `main` con merge commit |
| Equipos | `maintainers` (admin), `dotnet`, `node`, `java` (escritura). Permiso base: lectura |
| Tablero | Project #1 "Nous · Tablero del proyecto". Vistas: Mis tareas, Tablero, Por sprint, Por repo, Bloqueados y prioridad alta, Roadmap |
| Automatizaciones | Activas: Item added → Backlog, PR linked → En revisión, PR merged → Hecho, Item closed → Hecho, Auto-close issue, Auto-add sub-issues, Auto-add (nous-api-core). Las plantillas de issues agregan al tablero en todos los repos |
| Sprints | 6 milestones (Sprint 0 a Sprint 5), 52 issues iniciales, 56 asignaciones |
| Seguridad | Dependabot (alertas + PRs de seguridad + actualizaciones), CODEOWNERS por módulo, CI en cada PR |

## Equipo

| Código | Usuario | Rol |
|---|---|---|
| LP | leonardo-200224 | Líder técnico, Node, Azure/despliegue, notificaciones, portal universidades y admin en la web |
| CS-1 | ChrisOnfroy | C#: base de la API, auth JWT, pruebas de arquitectura |
| CS-2 | KevinGo24 | C#: modelo de datos, catálogo, búsqueda; revisa PRs de Java |
| CS-3 | juanjo2409 | C#: universidades, programas, favoritos, solicitudes, admin |
| ND-1 | rodriguezvjhona-droid | Next.js: web pública |
| JV-1 | IsaacRG5 | Java: recomendador (test RIASEC) |

Detalle completo: `nous-docs/04-equipo-y-responsabilidades.md`.

## Pendiente

- [ ] Mergear los PRs que cambian `rumbo-edu` → `nous-edu` en los 7 repos (.github-private#2, nous-docs#12, nous-infra#10, nous-api-core#24, nous-web#20, nous-notifications#11, nous-recommender#14).
- [ ] Exigir 2FA: Settings → Authentication security (todos ya lo tienen).
- [ ] Elegir logo entre `branding/nous-tres-versiones/` (emblema, rombo, inclinado), generar SVG final y subirlo en Settings → Profile. Borrar las demás carpetas de `branding/` cuando se elija.
- [ ] Opcional: segundo owner de la organización (sugerido: ChrisOnfroy).
- [ ] Opcional: GitHub Team gratis vía GitHub Education → volver a correr `protect_branches` para proteger `main` y `develop`.
- [ ] Release `develop` → `main` en los repos cuando se cierre el Sprint 0.
- [ ] Azure: correr `nous-infra/azure/provision.sh` y cargar secretos `AZURE_PUBLISH_PROFILE_*` en cada repo (ver `nous-docs/09-despliegue.md`).

## Limitaciones conocidas (plan Free)

- Sin protección de ramas en repos privados: la regla de trabajar siempre con PR depende del equipo.
- *Auto-add to project* solo para un repo; por eso las plantillas de issues llevan `projects: ["nous-edu/1"]`.
- Las vistas del tablero se crean por API (`POST orgs/nous-edu/projectsV2/1/views`), pero no se pueden borrar ni reordenar por API.
