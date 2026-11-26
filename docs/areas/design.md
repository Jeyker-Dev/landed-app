# Diseño

## Design system

Vive en [stitch-design.md](stitch-design.md): es el archivo que se sube a Stitch como DESIGN.md, así que contiene solo el design system.

Dirección elegida: **Torre de control**. Cielo nocturno con señales verdes de pista y balizas ámbar; cada postulación es un vuelo (Guardada, Despegó, En vuelo, Aproximación, Aterrizó, Desviado). Se eligió frente a una dirección "minimal productivo" porque cuenta el nombre, convierte una experiencia ansiosa en algo que se siente bajo control y se diferencia de LifeForge (cálido) y Finance (violeta).

Inspiración: Flighty (estados y línea de tiempo), tableros "Departures", tarjetas de embarque, triage de Superhuman, densidad de Linear.

## Pantallas en Stitch

- Proyecto de Stitch: **Landed**, id `16638738770130892187`.
- Design system: `assets/3e171f69c5414b4790c87b35c9685dca` (creado desde `stitch-design.md`, dispositivo MOBILE).

**Decisión (ADR-004, 26 nov 2026):** las capturas y el HTML de este repositorio son la fuente de verdad visual; Flutter se construye desde ellos y desde [stitch-design.md](stitch-design.md). Stitch queda como herramienta de generación inicial y guarda la versión original, sin corregir: `edit_screens` respondió que aplicó las correcciones, pero no persistió ni el HTML ni la captura, y `update_screen` exige la captura en base64 dentro de la llamada. Las capturas corregidas se renderizan desde [screens/html/](screens/html/) con Chrome headless a 390 px de ancho y escala 2.

| Pantalla | Id de Stitch | Captura | Qué muestra |
|---|---|---|---|
| Feed | `60128d740098435c999dc4e943a2d215` | [feed.png](screens/feed.png) | DailyBrief (ofertas sobre 80 %, follow-ups, próxima entrevista), JobCard de Vercel con MatchScore 92 y chips, botones Descartar/Guardar y barra inferior con Feed activo. |
| Detalle de oferta | `6a05e7fc012e4a13901df5ec3b44c6ad` | [detalle-oferta.png](screens/detalle-oferta.png) | Encabezado de la oferta con RemoteBadge, fuente y enlace original; MatchScore 92 con desglose; descripción en cuatro secciones; botones fijos "Registrar postulación" y "Postular". |
| Postulaciones | `26190dda28a34566b76746df081351da` | [postulaciones.png](screens/postulaciones.png) | Tablero "Departures" con filtros por estado y ocho DepartureRows que cubren los seis estados, botón "Registrar postulación" y barra inferior. |
| Detalle de postulación | `e8b9a22ab24a4ae7acbf4622a2752856` | [detalle-postulacion.png](screens/detalle-postulacion.png) | BoardingPass de Nubank con corte perforado, estado APROXIMACIÓN y próxima acción; "Bitácora de vuelo" con cinco eventos y su origen (Manual o Email); botón fijo "Hacer seguimiento". |

### Lo que salió bien

- Fondo, superficies y colores de estado usan los hex de `stitch-design.md`; cada estado va con nombre en Plex Mono mayúsculas e ícono, así que el color nunca es la única señal.
- IBM Plex Sans y Plex Mono aplicados según el rol; fechas cortas ("hace 3 d", "12 nov").
- BoardingPass con corte perforado y muescas, y FlightTimeline con origen de cada evento, tal como se pidieron.
- Los elementos fijos (barra inferior, botones, botón flotante) dejan espacio y no tapan contenido.
- "Desviado" se muestra en su color sin tono de alarma; en el detalle de oferta, "Inglés C1 ✗" va en gris neutro.

### Correcciones aplicadas (versión del repositorio)

- **Postulaciones**: título "Postulaciones" y destino activo Postulaciones en la barra inferior; encabezado del tablero con "EMPRESA / PUESTO" y "ESTADO / ÚLTIMO" (apilados, igual que las filas); sin etiquetas inventadas junto a la empresa.
- **Detalle de postulación**: título "Postulación"; etiqueta "ESTADO"; los dos chips "Manual" con el mismo ícono de lápiz; botón "Hacer seguimiento" con ícono de enviar.
- **Detalle de oferta**: título "Oferta"; fuente en una línea ("vía Remotive · publicada hace 2 d"); "Registrar postulación" con contorno e ícono de lápiz; descripción acortada.
- **Feed**: un solo título "Feed" con la fecha; DailyBrief "RESUMEN DE HOY" sin hora; "Inglés C1 ✗" y "Descartar" en gris neutro; puesto en una sola línea de título; zona horaria en su propia línea.
- **Todas**: sin "LIVE", "RADAR ACTIVO", "TWR-01", "ATC-01", "SYNC", "REF", "PRIORIDAD ALTA", "en rampa", "Vector óptimo…", "Google Meet" ni el botón de avatar; "mañana 10:00" en minúscula; sin el toast y el script de demo que traían texto inventado.
- **Texto ≥ 12px**: el HTML original de Stitch tenía textos de 10–11px (etiquetas, chips, "hace N d") que en las capturas no se notaban; ahora todo usa `label`/`board` (12px) o más.
- **Colores**: los tokens del HTML usan los hex de [stitch-design.md](stitch-design.md) (`primary` #3DDC97, `on-primary` #0B1220, `on-surface` #E8EEF7, `on-surface-variant` #9AA8BF) en lugar de los derivados de Material 3.

## Pendientes

- Una pantalla nueva se genera en Stitch y después se corrige en `screens/html/`; no se vuelve a sincronizar con Stitch.
- Stitch deriva sus propios tokens de Material 3 a partir del primary: renderiza el verde como `#61F9B1` y `on_primary` como `#003822`. Cualquier pantalla nueva que se genere en Stitch va a volver a traerlos. En Flutter mandan los hex de [stitch-design.md](stitch-design.md).
