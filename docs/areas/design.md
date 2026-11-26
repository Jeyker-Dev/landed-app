# Diseño

## Design system

Vive en [stitch-design.md](stitch-design.md): es el archivo que se sube a Stitch como DESIGN.md, así que contiene solo el design system.

Dirección elegida: **Torre de control**. Cielo nocturno con señales verdes de pista y balizas ámbar; cada postulación es un vuelo (Guardada, Despegó, En vuelo, Aproximación, Aterrizó, Desviado). Se eligió frente a una dirección "minimal productivo" porque cuenta el nombre, convierte una experiencia ansiosa en algo que se siente bajo control y se diferencia de LifeForge (cálido) y Finance (violeta).

Inspiración: Flighty (estados y línea de tiempo), tableros "Departures", tarjetas de embarque, triage de Superhuman, densidad de Linear.

## Pantallas en Stitch

- Proyecto de Stitch: **Landed**, id `16638738770130892187`.
- Design system: `assets/3e171f69c5414b4790c87b35c9685dca` (creado desde `stitch-design.md`, dispositivo MOBILE).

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

## Pendientes

Correcciones a pedir en Stitch:

- **Postulaciones**: la barra superior dice "FEED" y la barra inferior marca **Feed** como activo; debe decir "Postulaciones" y marcar Postulaciones.
- **Postulaciones**: falta la columna "ESTADO" en el encabezado del tablero.
- **Postulaciones**: etiquetas inventadas junto a la empresa ("LATAM", "ARG", "OFERTA", "FINTECH", "HÍBRIDO", "ASYNCH"). Sobran, y "HÍBRIDO" contradice el foco en remoto; quitarlas.
- **Detalle de postulación**: el título dice "Detalle De Oferta"; debe decir "Postulación".
- **Detalle de oferta**: el título dice "Detalle De Oferta" (en Title Case); debe decir "Oferta".
- **Feed**: "Inglés C1 ✗" va en el rojo de Desviado (#F07178); debe ir en gris neutro, como en el detalle de oferta.
- **Contenido inventado en todas las pantallas**: "LIVE", "RADAR ACTIVO", "TWR-01", "ATC-01", "SYNC 14:02 UTC", "REF: VCL-809", "PRIORIDAD ALTA", "en rampa", "Vector óptimo para aterrizar este puesto", "Plataforma Google Meet" y el botón de avatar arriba a la derecha (Perfil ya está en la barra inferior). Quitarlo o mantener solo lo que tenga un dato real detrás.
- **Detalle de postulación**: los dos chips "Manual" usan íconos distintos (lista con lápiz y mano); unificar.
- **Detalle de oferta**: "Registrar postulación" usa un ícono de marcador con "+", que se confunde con "Guardar"; usar un ícono de lápiz o de registro.
- **Formato de fechas**: "Mañana 10:00 (UTC-3)" en mayúscula; el design system usa "mañana 10:00".

Nota para Flutter:

- Stitch deriva sus propios tokens de Material 3 a partir del primary: renderiza el verde como `#61F9B1` (medido en las capturas) en lugar de `#3DDC97`, y `on_primary` como `#003822` en lugar de `#0B1220`. En Flutter mandan los hex de [stitch-design.md](stitch-design.md); las capturas sirven para layout y jerarquía, no como fuente de color.
