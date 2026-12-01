# Changelog

## 2026-11-30

- Dirección de reenvío en el home provisorio (`lib/features/profile/`): dominio (`UserProfile`, `ProfileGateway`), `HttpProfileGateway` sobre `GET /users/me` usando `apiClientProvider`, `userProfileProvider` y `ForwardingAddressCard` con dirección seleccionable en `TowerText.board`, copia al portapapeles (`SnackBar` "Address copied") y estados de carga y error con botón `Retry`.
- Tests unitarios para `HttpProfileGateway` y tests de widgets para `ForwardingAddressCard` (carga, dirección, copia al portapapeles, error y reintento).

## 2026-11-28

- Login contra `landed-api` (`POST /auth/token`, `/auth/refresh`, `/auth/logout`): dominio y puertos en `lib/features/auth/`, `SecureTokenStore` con `flutter_secure_storage`, cliente `Dio` con `AuthInterceptor` y `TokenRefresher` deduplicado ante 401, `AuthController`, `LoginScreen` con tema Torre de control, `go_router` (`/splash`, `/login`, `/`), home mínimo "Feed" con "Cerrar sesión" y `API_BASE_URL` por `--dart-define`.
- Tests unitarios y de widgets con fakes en memoria para gateway HTTP, refresh concurrente, interceptor 401, controlador y flujo completo de login/logout.
- App Flutter para Android en la raíz del repo, con Riverpod, el tema "Torre de control" (`lib/app/theme.dart`) y una pantalla de inicio provisoria.
- Tests del tema que fijan los hex de `stitch-design.md` y el mínimo de 12px, y test de humo de la app.
- CI de GitHub Actions con `dart format`, `flutter analyze` y `flutter test`.

## 2026-11-26

- Pantallas clave generadas en Stitch (Feed, Detalle de oferta, Postulaciones y Detalle de postulación) y corregidas en el repo: capturas en `docs/areas/screens/` y HTML en `docs/areas/screens/html/`.
- ADR-004 en FunWork: el repositorio es la fuente de verdad visual, no Stitch.
- Tareas de la Fase 0 cargadas en FunWork.
- `landed-api` creado desde `fastapi-starter-kit`, con CI en verde: https://github.com/Jeyker-Dev/landed-api.
