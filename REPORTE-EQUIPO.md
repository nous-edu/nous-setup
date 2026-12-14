# Reporte del equipo Nous

Generado el 14/12/2026 17:13 desde GitHub con `python3 scripts/reporte-equipo.py`. **No se edita a mano**: se vuelve a generar.

**Avance general:** 0 de 52 tareas terminadas.

## Cuellos de botella (si no avanzan, otros no pueden avanzar)

| Tarea | Responsable | Estado | Tiene esperando a (directo o en cadena) | Tareas bloqueadas |
|---|---|---|---|---|
| [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) Scaffold de la solución .NET 10 con arquitectura hexagonal | @ChrisOnfroy | En progreso | @IsaacRG5, @KevinGo24, @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid | 29 |
| [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) Modelo de datos y migraciones iniciales | @KevinGo24 | Backlog | @IsaacRG5, @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid | 14 |
| [nous-api-core#6](https://github.com/nous-edu/nous-api-core/issues/6) Registro e inicio de sesión con JWT y roles | @ChrisOnfroy | Backlog | @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid | 12 |
| [nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) Registro de universidad con estado pendiente de verificación | @juanjo2409 | Backlog | @leonardo-200224, @rodriguezvjhona-droid | 8 |
| [nous-recommender#3](https://github.com/nous-edu/nous-recommender/issues/3) Scaffold Spring Boot con Java 21, Maven y arquitectura hexagonal | @IsaacRG5 | Por hacer | @leonardo-200224, @rodriguezvjhona-droid | 6 |
| [nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) Endpoints del catálogo de carreras | @KevinGo24 | Backlog | @IsaacRG5, @rodriguezvjhona-droid | 5 |
| [nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) Búsqueda de programas con filtros y paginación | @KevinGo24 | Backlog | @juanjo2409, @rodriguezvjhona-droid | 4 |
| [nous-notifications#3](https://github.com/nous-edu/nous-notifications/issues/3) Scaffold del servicio Express con TypeScript y arquitectura hexagonal | @leonardo-200224 | Por hacer | @juanjo2409 | 8 |
| [nous-web#3](https://github.com/nous-edu/nous-web/issues/3) Scaffold Next.js con TypeScript, Tailwind y ESLint | @rodriguezvjhona-droid | Por hacer | @leonardo-200224 | 5 |
| [nous-recommender#4](https://github.com/nous-edu/nous-recommender/issues/4) Diseñar el test vocacional (modelo RIASEC) | @IsaacRG5 | Backlog | @rodriguezvjhona-droid | 5 |

## Resumen por persona

| Persona | En progreso | En revisión | Por hacer | Backlog | Hechas | Ramas | PRs abiertos | Última actividad |
|---|---|---|---|---|---|---|---|---|
| @ChrisOnfroy (CS-1) | 1 | 0 | 3 | 2 | 0 | 1 | 0 | hace 1 día |
| @KevinGo24 (CS-2) | 0 | 0 | 0 | 6 | 0 | 0 | 0 | sin commits en ramas |
| @juanjo2409 (CS-3) | 0 | 0 | 0 | 8 | 0 | 0 | 0 | sin commits en ramas |
| @rodriguezvjhona-droid (ND-1) | 1 | 0 | 2 | 8 | 0 | 0 | 0 | sin commits en ramas |
| @IsaacRG5 (JV-1) | 0 | 0 | 1 | 6 | 0 | 0 | 0 | sin commits en ramas |
| @leonardo-200224 (LP) | 1 | 0 | 5 | 12 | 0 | 0 | 0 | sin commits en ramas |

## CS-1 · @ChrisOnfroy — Base de la API y autenticación (C#)

**Está haciendo:** [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) Scaffold de la solución .NET 10 con arquitectura hexagonal (En progreso)
- Rama `feature/#3-implementar-arquitecura-hexagonal` en nous-api-core, último commit hace 1 día, **sin PR abierto**

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) Scaffold de la solución .NET 10 con arquitectura hexagonal | Sprint 0 | En progreso | nada, puede empezar | @IsaacRG5, @KevinGo24, @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid |
| [nous-api-core#4](https://github.com/nous-edu/nous-api-core/issues/4) Dockerfile de api-core para el entorno local | Sprint 0 | Por hacer | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | @leonardo-200224 |
| [nous-api-core#19](https://github.com/nous-edu/nous-api-core/issues/19) Pruebas de arquitectura con NetArchTest | Sprint 0 | Por hacer | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | - |
| [nous-docs#7](https://github.com/nous-edu/nous-docs/issues/7) Leer en equipo la arquitectura hexagonal y resolver dudas | Sprint 0 | Por hacer | nada, puede empezar | - |
| [nous-api-core#6](https://github.com/nous-edu/nous-api-core/issues/6) Registro e inicio de sesión con JWT y roles | Sprint 1 | Backlog | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid |
| [nous-api-core#17](https://github.com/nous-edu/nous-api-core/issues/17) Pruebas de integración de endpoints críticos | Sprint 5 | Backlog | nada, puede empezar | - |

## CS-2 · @KevinGo24 — Catálogo y búsqueda (C#)

**Está haciendo:** nada marcado en progreso

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) Modelo de datos y migraciones iniciales | Sprint 1 | Backlog | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | @IsaacRG5, @juanjo2409, @leonardo-200224, @rodriguezvjhona-droid |
| [nous-api-core#8](https://github.com/nous-edu/nous-api-core/issues/8) Seed de datos de ejemplo | Sprint 1 | Backlog | [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) (@KevinGo24, Backlog) | - |
| [nous-docs#4](https://github.com/nous-edu/nous-docs/issues/4) Publicar contrato OpenAPI v1 de api-core | Sprint 1 | Backlog | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso)<br>[nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) (@KevinGo24, Backlog)<br>[nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) (@KevinGo24, Backlog) | - |
| [nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) Endpoints del catálogo de carreras | Sprint 2 | Backlog | [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) (@KevinGo24, Backlog) | @IsaacRG5, @rodriguezvjhona-droid |
| [nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) Búsqueda de programas con filtros y paginación | Sprint 2 | Backlog | [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) (@KevinGo24, Backlog) | @juanjo2409, @rodriguezvjhona-droid |
| [nous-api-core#17](https://github.com/nous-edu/nous-api-core/issues/17) Pruebas de integración de endpoints críticos | Sprint 5 | Backlog | nada, puede empezar | - |

## CS-3 · @juanjo2409 — Universidades y portal (C#)

**Está haciendo:** nada marcado en progreso

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) Registro de universidad con estado pendiente de verificación | Sprint 1 | Backlog | [nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso)<br>[nous-api-core#6](https://github.com/nous-edu/nous-api-core/issues/6) (@ChrisOnfroy, Backlog) | @leonardo-200224, @rodriguezvjhona-droid |
| [nous-api-core#11](https://github.com/nous-edu/nous-api-core/issues/11) Detalle de universidad con sus programas | Sprint 2 | Backlog | [nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) (@juanjo2409, Backlog)<br>[nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) (@KevinGo24, Backlog) | @rodriguezvjhona-droid |
| [nous-api-core#12](https://github.com/nous-edu/nous-api-core/issues/12) Portal universidad: editar perfil institucional | Sprint 3 | Backlog | [nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) (@juanjo2409, Backlog) | @leonardo-200224 |
| [nous-api-core#13](https://github.com/nous-edu/nous-api-core/issues/13) Portal universidad: CRUD de programas académicos | Sprint 3 | Backlog | [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) (@KevinGo24, Backlog)<br>[nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) (@juanjo2409, Backlog) | @leonardo-200224 |
| [nous-api-core#14](https://github.com/nous-edu/nous-api-core/issues/14) Panel admin: aprobar o rechazar universidades | Sprint 3 | Backlog | [nous-api-core#7](https://github.com/nous-edu/nous-api-core/issues/7) (@juanjo2409, Backlog)<br>[nous-notifications#5](https://github.com/nous-edu/nous-notifications/issues/5) (@leonardo-200224, Backlog) | @leonardo-200224 |
| [nous-api-core#15](https://github.com/nous-edu/nous-api-core/issues/15) Favoritos del estudiante | Sprint 3 | Backlog | [nous-api-core#5](https://github.com/nous-edu/nous-api-core/issues/5) (@KevinGo24, Backlog)<br>[nous-api-core#6](https://github.com/nous-edu/nous-api-core/issues/6) (@ChrisOnfroy, Backlog) | @rodriguezvjhona-droid |
| [nous-api-core#16](https://github.com/nous-edu/nous-api-core/issues/16) Solicitudes de información de estudiante a universidad | Sprint 4 | Backlog | [nous-notifications#5](https://github.com/nous-edu/nous-notifications/issues/5) (@leonardo-200224, Backlog) | - |
| [nous-api-core#17](https://github.com/nous-edu/nous-api-core/issues/17) Pruebas de integración de endpoints críticos | Sprint 5 | Backlog | nada, puede empezar | - |

## ND-1 · @rodriguezvjhona-droid — Web del estudiante (Next.js)

**Está haciendo:** [nous-docs#3](https://github.com/nous-edu/nous-docs/issues/3) Wireframes en Figma: portal estudiante, portal universidad y admin (En progreso)

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-docs#3](https://github.com/nous-edu/nous-docs/issues/3) Wireframes en Figma: portal estudiante, portal universidad y admin | Sprint 0 | En progreso | nada, puede empezar | - |
| [nous-web#3](https://github.com/nous-edu/nous-web/issues/3) Scaffold Next.js con TypeScript, Tailwind y ESLint | Sprint 0 | Por hacer | nada, puede empezar | @leonardo-200224 |
| [nous-web#4](https://github.com/nous-edu/nous-web/issues/4) Layout base y componentes UI reutilizables | Sprint 0 | Por hacer | [nous-web#3](https://github.com/nous-edu/nous-web/issues/3) (@rodriguezvjhona-droid, Por hacer) | @leonardo-200224 |
| [nous-web#5](https://github.com/nous-edu/nous-web/issues/5) Login y registro de estudiante y universidad | Sprint 1 | Backlog | [nous-web#4](https://github.com/nous-edu/nous-web/issues/4) (@rodriguezvjhona-droid, Por hacer)<br>[nous-web#6](https://github.com/nous-edu/nous-web/issues/6) (@rodriguezvjhona-droid, Backlog)<br>[nous-api-core#6](https://github.com/nous-edu/nous-api-core/issues/6) (@ChrisOnfroy, Backlog) | - |
| [nous-web#6](https://github.com/nous-edu/nous-web/issues/6) Cliente HTTP y manejo de sesión JWT | Sprint 1 | Backlog | [nous-web#3](https://github.com/nous-edu/nous-web/issues/3) (@rodriguezvjhona-droid, Por hacer) | @leonardo-200224 |
| [nous-web#7](https://github.com/nous-edu/nous-web/issues/7) Página de inicio y buscador de carreras | Sprint 2 | Backlog | [nous-web#4](https://github.com/nous-edu/nous-web/issues/4) (@rodriguezvjhona-droid, Por hacer)<br>[nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) (@KevinGo24, Backlog) | - |
| [nous-web#8](https://github.com/nous-edu/nous-web/issues/8) Resultados de búsqueda con filtros | Sprint 2 | Backlog | [nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) (@KevinGo24, Backlog) | - |
| [nous-web#9](https://github.com/nous-edu/nous-web/issues/9) Detalle de carrera, programa y universidad | Sprint 2 | Backlog | [nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) (@KevinGo24, Backlog)<br>[nous-api-core#10](https://github.com/nous-edu/nous-api-core/issues/10) (@KevinGo24, Backlog)<br>[nous-api-core#11](https://github.com/nous-edu/nous-api-core/issues/11) (@juanjo2409, Backlog) | - |
| [nous-web#13](https://github.com/nous-edu/nous-web/issues/13) Interfaz del test vocacional y resultados | Sprint 4 | Backlog | [nous-recommender#6](https://github.com/nous-edu/nous-recommender/issues/6) (@IsaacRG5, Backlog)<br>[nous-recommender#7](https://github.com/nous-edu/nous-recommender/issues/7) (@IsaacRG5, Backlog) | - |
| [nous-web#14](https://github.com/nous-edu/nous-web/issues/14) Mis favoritos y comparador de programas | Sprint 4 | Backlog | [nous-api-core#15](https://github.com/nous-edu/nous-api-core/issues/15) (@juanjo2409, Backlog) | - |
| [nous-web#15](https://github.com/nous-edu/nous-web/issues/15) Responsive, accesibilidad y SEO básico | Sprint 5 | Backlog | nada, puede empezar | - |

## JV-1 · @IsaacRG5 — Test vocacional (Java)

**Está haciendo:** nada marcado en progreso

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-recommender#3](https://github.com/nous-edu/nous-recommender/issues/3) Scaffold Spring Boot con Java 21, Maven y arquitectura hexagonal | Sprint 0 | Por hacer | nada, puede empezar | @leonardo-200224, @rodriguezvjhona-droid |
| [nous-recommender#4](https://github.com/nous-edu/nous-recommender/issues/4) Diseñar el test vocacional (modelo RIASEC) | Sprint 1 | Backlog | nada, puede empezar | @rodriguezvjhona-droid |
| [nous-recommender#5](https://github.com/nous-edu/nous-recommender/issues/5) Modelo de datos y banco de preguntas | Sprint 2 | Backlog | [nous-recommender#3](https://github.com/nous-edu/nous-recommender/issues/3) (@IsaacRG5, Por hacer)<br>[nous-recommender#4](https://github.com/nous-edu/nous-recommender/issues/4) (@IsaacRG5, Backlog) | @rodriguezvjhona-droid |
| [nous-recommender#6](https://github.com/nous-edu/nous-recommender/issues/6) Responder el test y calcular el perfil | Sprint 3 | Backlog | [nous-recommender#5](https://github.com/nous-edu/nous-recommender/issues/5) (@IsaacRG5, Backlog) | @rodriguezvjhona-droid |
| [nous-recommender#7](https://github.com/nous-edu/nous-recommender/issues/7) Recomendar carreras consultando api-core | Sprint 4 | Backlog | [nous-api-core#9](https://github.com/nous-edu/nous-api-core/issues/9) (@KevinGo24, Backlog) | @rodriguezvjhona-droid |
| [nous-recommender#8](https://github.com/nous-edu/nous-recommender/issues/8) Historial de resultados del estudiante | Sprint 4 | Backlog | [nous-recommender#6](https://github.com/nous-edu/nous-recommender/issues/6) (@IsaacRG5, Backlog) | - |
| [nous-recommender#9](https://github.com/nous-edu/nous-recommender/issues/9) Pruebas unitarias del algoritmo de puntuación | Sprint 5 | Backlog | [nous-recommender#6](https://github.com/nous-edu/nous-recommender/issues/6) (@IsaacRG5, Backlog) | - |

## LP · @leonardo-200224 — Líder, Azure, notificaciones y portal (Node)

**Está haciendo:** [nous-docs#3](https://github.com/nous-edu/nous-docs/issues/3) Wireframes en Figma: portal estudiante, portal universidad y admin (En progreso)

| Tarea | Sprint | Estado | Necesita antes | Tiene esperando a (directo o en cadena) |
|---|---|---|---|---|
| [nous-docs#3](https://github.com/nous-edu/nous-docs/issues/3) Wireframes en Figma: portal estudiante, portal universidad y admin | Sprint 0 | En progreso | nada, puede empezar | - |
| [nous-docs#1](https://github.com/nous-edu/nous-docs/issues/1) Completar nombres y usuarios del equipo en 04-equipo | Sprint 0 | Por hacer | nada, puede empezar | - |
| [nous-docs#2](https://github.com/nous-edu/nous-docs/issues/2) Validar visión y alcance del MVP con todo el equipo | Sprint 0 | Por hacer | nada, puede empezar | - |
| [nous-infra#1](https://github.com/nous-edu/nous-infra/issues/1) Docker Compose local con PostgreSQL y todos los servicios | Sprint 0 | Por hacer | [nous-api-core#4](https://github.com/nous-edu/nous-api-core/issues/4) (@ChrisOnfroy, Por hacer)<br>[nous-notifications#3](https://github.com/nous-edu/nous-notifications/issues/3) (@leonardo-200224, Por hacer)<br>[nous-recommender#3](https://github.com/nous-edu/nous-recommender/issues/3) (@IsaacRG5, Por hacer) | - |
| [nous-infra#2](https://github.com/nous-edu/nous-infra/issues/2) Crear la suscripción de Azure y la alerta de presupuesto | Sprint 0 | Por hacer | nada, puede empezar | - |
| [nous-notifications#3](https://github.com/nous-edu/nous-notifications/issues/3) Scaffold del servicio Express con TypeScript y arquitectura hexagonal | Sprint 0 | Por hacer | nada, puede empezar | @juanjo2409 |
| [nous-api-core#20](https://github.com/nous-edu/nous-api-core/issues/20) Workflow de despliegue a Azure funcionando | Sprint 1 | Backlog | [nous-infra#3](https://github.com/nous-edu/nous-infra/issues/3) (@leonardo-200224, Backlog)<br>[nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | - |
| [nous-infra#3](https://github.com/nous-edu/nous-infra/issues/3) Crear la infraestructura en Azure con provision.sh y primer despliegue de staging | Sprint 1 | Backlog | [nous-infra#2](https://github.com/nous-edu/nous-infra/issues/2) (@leonardo-200224, Por hacer)<br>[nous-api-core#3](https://github.com/nous-edu/nous-api-core/issues/3) (@ChrisOnfroy, En progreso) | - |
| [nous-notifications#4](https://github.com/nous-edu/nous-notifications/issues/4) Subida de logos e imágenes a Azure Blob Storage | Sprint 3 | Backlog | [nous-notifications#3](https://github.com/nous-edu/nous-notifications/issues/3) (@leonardo-200224, Por hacer) | - |
| [nous-web#10](https://github.com/nous-edu/nous-web/issues/10) Portal universidad: dashboard y perfil institucional | Sprint 3 | Backlog | [nous-web#4](https://github.com/nous-edu/nous-web/issues/4) (@rodriguezvjhona-droid, Por hacer)<br>[nous-web#6](https://github.com/nous-edu/nous-web/issues/6) (@rodriguezvjhona-droid, Backlog)<br>[nous-api-core#12](https://github.com/nous-edu/nous-api-core/issues/12) (@juanjo2409, Backlog)<br>[nous-notifications#4](https://github.com/nous-edu/nous-notifications/issues/4) (@leonardo-200224, Backlog) | - |
| [nous-web#11](https://github.com/nous-edu/nous-web/issues/11) Portal universidad: gestión de programas | Sprint 3 | Backlog | [nous-api-core#13](https://github.com/nous-edu/nous-api-core/issues/13) (@juanjo2409, Backlog) | - |
| [nous-web#12](https://github.com/nous-edu/nous-web/issues/12) Panel de administración | Sprint 3 | Backlog | [nous-api-core#14](https://github.com/nous-edu/nous-api-core/issues/14) (@juanjo2409, Backlog) | - |
| [nous-notifications#5](https://github.com/nous-edu/nous-notifications/issues/5) Envío de correos transaccionales | Sprint 4 | Backlog | [nous-notifications#3](https://github.com/nous-edu/nous-notifications/issues/3) (@leonardo-200224, Por hacer) | @juanjo2409 |
| [nous-notifications#6](https://github.com/nous-edu/nous-notifications/issues/6) Plantillas de correo | Sprint 4 | Backlog | [nous-notifications#5](https://github.com/nous-edu/nous-notifications/issues/5) (@leonardo-200224, Backlog) | - |
| [nous-docs#5](https://github.com/nous-edu/nous-docs/issues/5) Preparar guion y presentación de la demo final | Sprint 5 | Backlog | nada, puede empezar | - |
| [nous-infra#4](https://github.com/nous-edu/nous-infra/issues/4) Despliegue de producción en Azure de todos los servicios | Sprint 5 | Backlog | [nous-infra#3](https://github.com/nous-edu/nous-infra/issues/3) (@leonardo-200224, Backlog) | - |
| [nous-infra#5](https://github.com/nous-edu/nous-infra/issues/5) Dominio propio y HTTPS | Sprint 5 | Backlog | [nous-infra#4](https://github.com/nous-edu/nous-infra/issues/4) (@leonardo-200224, Backlog) | - |
| [nous-web#15](https://github.com/nous-edu/nous-web/issues/15) Responsive, accesibilidad y SEO básico | Sprint 5 | Backlog | nada, puede empezar | - |

