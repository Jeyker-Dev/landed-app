# Changelog

## 2026-11-28

- App Flutter para Android en la raíz del repo, con Riverpod, el tema "Torre de control" (`lib/app/theme.dart`) y una pantalla de inicio provisoria.
- Tests del tema que fijan los hex de `stitch-design.md` y el mínimo de 12px, y test de humo de la app.
- CI de GitHub Actions con `dart format`, `flutter analyze` y `flutter test`.

## 2026-11-26

- Pantallas clave generadas en Stitch (Feed, Detalle de oferta, Postulaciones y Detalle de postulación) y corregidas en el repo: capturas en `docs/areas/screens/` y HTML en `docs/areas/screens/html/`.
- ADR-004 en FunWork: el repositorio es la fuente de verdad visual, no Stitch.
- Tareas de la Fase 0 cargadas en FunWork.
- `landed-api` creado desde `fastapi-starter-kit`, con CI en verde: https://github.com/Jeyker-Dev/landed-api.
