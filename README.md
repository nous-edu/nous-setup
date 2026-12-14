# Nous · Kit de arranque de la organización

Esta carpeta es la **semilla** del proyecto: contiene todo lo necesario para crear la organización de
GitHub ya organizada (repos, equipos, permisos, tablero, backlog, plantillas y documentación).
Después del setup, el equipo trabaja en los repos clonados desde GitHub, no aquí.

> **La organización ya está creada:** `nous-edu`. Para seguir administrándola desde otro PC, lee
> [ESTADO.md](ESTADO.md): explica qué está hecho, qué falta y cómo retomar.
>
> **Importante:** `repos/<nombre>/` es el contenido *inicial* con el que se creó cada repo. La versión
> vigente está en GitHub (`nous-edu/<repo>`, rama `develop`). Para editar documentación o código,
> clona el repo real; no edites `repos/`.

```
config/org.env          nombre de la organización
config/members.csv      usuarios de GitHub del equipo
scripts/setup-github.sh crea y configura todo en GitHub (idempotente)
scripts/backlog.txt     issues iniciales por sprint (se pueden editar)
_shared/                plantillas que se copian a todos los repos (issues, PR, CONTRIBUTING)
repos/<nombre>/         contenido inicial de cada repositorio
scripts/asignaciones.txt responsable de cada issue
branding/               propuestas de logo (aún no se elige)
ESTADO.md               estado actual y tareas pendientes
REPORTE-EQUIPO.md       qué hace cada integrante, qué le falta y quién bloquea a quién
scripts/reporte-equipo.py regenera REPORTE-EQUIPO.md desde GitHub
```

## Pasos

1. **Crear la organización (solo se puede desde la web):**
   https://github.com/account/organizations/new → plan **Free** → nombre (ej. `nous-dev`).
2. **Configurar:** escribir ese nombre en `config/org.env` y los usuarios en `config/members.csv`.
3. **Iniciar sesión en GitHub CLI con los permisos necesarios:**
   ```bash
   gh auth login -s admin:org,project,workflow,repo
   ```
4. **Ejecutar:**
   ```bash
   ./scripts/setup-github.sh
   ```
5. **Pasos manuales finales** (2 minutos, en la web del proyecto de GitHub Projects):
   - *Workflows*: activar *Item added to project*, *Pull request linked to issue*, *Pull request merged*,
     *Item closed*, *Auto-close issue* y *Auto-add to project* (ver `nous-docs/05-flujo-de-trabajo.md`).
   - Las vistas se crean por API con `gh api -X POST orgs/<ORG>/projectsV2/1/views` (ver ESTADO.md).
6. **Opcional pero recomendado:** pedir GitHub Team gratis con GitHub Education y volver a correr el
   script para que proteja `main` y `develop`.

Se puede volver a ejecutar el script cuando quieras (por ejemplo al agregar integrantes o issues
al backlog): lo que ya existe no se duplica.

## Ver cómo va el equipo

```bash
python3 scripts/reporte-equipo.py   # actualiza REPORTE-EQUIPO.md con los datos actuales de GitHub
git add REPORTE-EQUIPO.md && git commit -m "docs: reporte del equipo" && git push
```

El reporte muestra los **cuellos de botella** (tareas que tienen a otros esperando), el resumen por persona
y el detalle de cada integrante: qué está haciendo, sus ramas y PRs, qué le falta y de quién depende.
Las dependencias salen de la línea *Necesita antes* de cada issue.
