# Documentación de Landed

## Mapa

| Archivo | Qué contiene |
|---|---|
| [00-vision.md](00-vision.md) | Qué es Landed, el problema, el mercado, las fuentes legales y los módulos |
| [01-architecture.md](01-architecture.md) | Stack, capas y convenciones |
| [roadmap.md](roadmap.md) | Fases del proyecto |
| [areas/](areas/) | Detalle por área: backend, frontend, database y design |
| Decisiones (FunWork) | Los ADR viven en el módulo de Decisiones de FunWork, proyecto Landed (id 4); no en este repo |
| Tareas (FunWork) | Las tareas viven en FunWork, proyecto Landed (id 4), en su área (frontend, backend, database o design); no en este repo |
| [changelog.md](changelog.md) | Qué se hizo y cuándo |

## Ciclo de trabajo

1. Antes de una tarea: leer `00-vision.md`, `01-architecture.md` y las áreas que toca. Crear la tarea en FunWork (proyecto Landed) si no existe y pasarla a `Doing`.
2. Implementar con test primero cuando haya una regla verificable, y dejar lint y tests en verde.
3. Al terminar: pasar la tarea a `Done` en FunWork con el commit en la descripción, agregar una entrada en `changelog.md`, actualizar el área si cambió una regla y registrar un ADR en FunWork si se tomó una decisión de arquitectura.
