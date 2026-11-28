# Frontend

## Convenciones

- App Flutter en la raíz de este repositorio, solo Android, organización `com.jeyker`. Estado con Riverpod (`flutter_riverpod`); `main.dart` envuelve la app en `ProviderScope`.
- Estructura: `lib/app/` para la app (`app.dart`, `theme.dart`, y más adelante el router); las features irán en `lib/features/<feature>/` con `domain`, `data` y `presentation`, como en LifeForge.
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
| App y tema | Shell con `ProviderScope`, tema Torre de control y una pantalla de inicio provisoria con el lema. |
| Login | Pendiente (Fase 0, tarea "Login en la app contra landed-api"). |

## Deuda técnica / pendientes

- Las fuentes IBM Plex Sans y Plex Mono todavía no están incluidas como assets: el tema declara las familias y Flutter cae a la fuente del sistema hasta que se agreguen los archivos en `pubspec.yaml`.
