# Frontend

## Convenciones

- App Flutter en la raíz de este repositorio, solo Android, organización `com.jeyker`. Estado con Riverpod (`flutter_riverpod`); `main.dart` envuelve la app en `ProviderScope`.
- Estructura: `lib/app/` para la app (`app.dart`, `theme.dart`, `router.dart`), `lib/core/network/` para la capa HTTP y `lib/features/<feature>/` con `domain`, `data` y `presentation`, como en LifeForge.
- Autenticación y red:
  - `lib/features/auth/` separa dominio (`AuthTokens`, `AuthStatus`, `AuthFailure`, `TokenStore`, `AuthGateway`), datos (`HttpAuthGateway` con `dio` sobre `/auth/token`, `/auth/refresh` y `/auth/logout`, y `SecureTokenStore` con `flutter_secure_storage`) y presentación (`AuthController` con Riverpod y `LoginScreen`).
  - `SecureTokenStore` guarda el refresh token antes del access token para evitar reusar un refresh token revocado si la app se cierra entre escrituras.
  - `lib/core/network/` expone `apiClientProvider` (`Dio` con `AuthInterceptor` y `TokenRefresher`): adjunta el `Bearer`, deduplica refreshes en paralelo ante un 401 y reintenta una sola vez; si el refresh devuelve 401 borra los tokens y redirige a `/login`, mientras que un error de red conserva la sesión.
  - `lib/app/router.dart` usa `go_router` con redirect reactivo al `authControllerProvider`: `/splash` mientras lee los tokens, `/login` sin sesión y `/` con sesión.
  - URL base de la API configurable con `--dart-define=API_BASE_URL=<url>`, con default `http://10.0.2.2:8000` (host desde el emulador Android). El manifiesto de `debug` habilita tráfico HTTP plano hacia la API local; en `release` queda bloqueado.
- Perfil y dirección de reenvío:
  - `lib/features/profile/` separa dominio (`UserProfile`, `ProfileGateway`), datos (`HttpProfileGateway` sobre `GET /users/me` usando `apiClientProvider` para aprovechar el bearer token y el refresh en 401) y presentación (`profileGatewayProvider`, `userProfileProvider` con reintentos automáticos desactivados para delegar el reintento al usuario, y `ForwardingAddressCard` en el home provisorio con dirección seleccionable en `TowerText.board`, copia al portapapeles y estados de carga y error).
- Tema "Torre de control" en `lib/app/theme.dart`:
  - `TowerColors` copia los hex de [stitch-design.md](stitch-design.md), incluidos los seis colores de estado de una postulación. Nunca se usan los tokens derivados por Stitch (por ejemplo primary `#61F9B1`).
  - `buildTowerTheme()` arma un `ThemeData` oscuro de Material 3 con esos colores, botones de 48 dp en forma de píldora y radio de 14px en tarjetas e inputs.
  - La escala tipográfica sigue el design system y ningún estilo baja de 12px. `TowerText.board` (Plex Mono, 12px, 500) es el estilo de estados, fechas y códigos; `TowerText.display` el de puntajes.
  - `test/app/theme_test.dart` fija los hex y los tamaños: si alguien cambia un color o baja un texto de 12px, el test falla.
- Las capturas de referencia están en [screens/](screens/) y su HTML en [screens/html/](screens/html/) (ADR-004: el repositorio es la fuente de verdad visual, no Stitch).

## Calidad

Antes de cada commit, lo mismo que corre el CI (`.github/workflows/ci.yml`, Flutter 3.41.6):

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## Estado actual por módulo

| Módulo | Estado |
|---|---|
| App y tema | Shell con `ProviderScope`, tema Torre de control y router de sesión (`go_router`). |
| Login | Hecho (Fase 0): pantalla de login contra `landed-api`, almacenamiento seguro de tokens, refresh deduplicado en 401 y home provisorio ("Feed") con cierre de sesión. |
| Perfil y dirección de reenvío | Hecho (Fase 0): tarjeta en el home provisorio que consulta `GET /users/me` vía `apiClientProvider`, muestra la dirección seleccionable en `TowerText.board`, permite copiarla al portapapeles y maneja carga/error con reintento. |

## Deuda técnica / pendientes

- Las fuentes IBM Plex Sans y Plex Mono todavía no están incluidas como assets: el tema declara las familias y Flutter cae a la fuente del sistema hasta que se agreguen los archivos en `pubspec.yaml`.
