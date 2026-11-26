# Design system — Landed (Torre de control)

## Producto

App Android (Material 3, Flutter) para buscar trabajo remoto y seguir postulaciones. Nace para uso propio y se diseña para abrirse al público.
Cadena central: ofertas de muchas fuentes → feed con puntaje → postulación → seguimiento automático por email.
Pregunta central de la app: "¿qué ofertas valen mi tiempo hoy y en qué estado está cada postulación?"
Lema: "Stop searching. Start landing."
Fuera de alcance en la UI: login social, iOS, postulación masiva automática.

## Tono

- Español neutro, tuteo, frases cortas. Primero el dato, después la explicación.
- Calma y control: la búsqueda de trabajo genera ansiedad; la app nunca la amplifica.
- Los rechazos se nombran "Desviado", nunca "Rechazado"; se muestran sin alarma.
- Verbos concretos: "Guardar", "Descartar", "Postular", "Registrar postulación", "Hacer seguimiento".

## Concepto visual

Torre de control: cielo nocturno, señales verdes de pista y balizas ámbar. Cada postulación es un vuelo con su estado.
Inspiración: Flighty (estados y línea de tiempo), tableros "Departures" de aeropuerto, tarjetas de embarque, triage de Superhuman.

### Estados de una postulación (vuelos)

| Estado | Nombre en la UI | Token | Ícono sugerido |
|---|---|---|---|
| Guardada | Guardada | status-saved | marcador |
| Postulada | Despegó | status-applied | avión despegando |
| Confirmada / en revisión | En vuelo | status-inflight | avión |
| Entrevista | Aproximación | status-interview | torre de control |
| Oferta | Aterrizó | status-offer | avión aterrizando |
| Rechazo | Desviado | status-diverted | flecha de desvío |

## Color

Color mode: DARK (default). Primary color: #3DDC97. Neutral (background): #0B1220. Roundness: 14px.

### Dark mode palette (default)

| Token (equivalente M3) | Hex | Uso |
|---|---|---|
| primary (primary) | #3DDC97 | CTA, puntaje alto, señal de avance |
| on-primary (on_primary) | #0B1220 | Texto e íconos sobre primary |
| background (background) | #0B1220 | Fondo (cielo nocturno) |
| surface (surface_container) | #131C2E | Tarjetas |
| surface-high (surface_container_high) | #1C2740 | Hojas inferiores, tarjetas de embarque |
| on-surface (on_surface) | #E8EEF7 | Texto principal |
| on-surface-muted (on_surface_variant) | #9AA8BF | Etiquetas, metadatos |
| outline (outline_variant) | #253250 | Solo divisores decorativos |
| outline-control (outline) | #6B7A94 | Bordes de inputs y controles |
| status-saved | #9AA8BF | Guardada |
| status-applied | #5AA9FF | Despegó |
| status-inflight | #8B9CFF | En vuelo |
| status-interview | #FFB547 | Aproximación (requiere acción) |
| status-offer | #3DDC97 | Aterrizó |
| status-diverted | #F07178 | Desviado |
| warning | #FFB547 | Follow-up pendiente, acción requerida |

### Light mode palette (reference)

| Token (equivalente M3) | Hex |
|---|---|
| primary (primary) | #0B7A52 |
| on-primary (on_primary) | #FFFFFF |
| background (background) | #F5F7FB |
| surface (surface_container) | #FFFFFF |
| surface-high (surface_container_high) | #E9EEF6 |
| on-surface (on_surface) | #0E1726 |
| on-surface-muted (on_surface_variant) | #4F5D75 |
| outline (outline_variant) | #D5DCE8 |
| outline-control (outline) | #7A879C |
| status-saved | #4F5D75 |
| status-applied | #1F5FBF |
| status-inflight | #4B4FC9 |
| status-interview | #8A5300 |
| status-offer | #0B7A52 |
| status-diverted | #B3261E |
| warning | #8A5300 |

Contraste verificado (WCAG AA): todo texto y color de estado ≥ 4,5:1 y outline-control ≥ 3:1 sobre background, surface y surface-high, en ambos modos. on-primary sobre primary: 10,6:1 (dark) y 5,4:1 (light).

- El color de estado nunca es la única señal: siempre va con nombre e ícono.
- El verde (primary) se reserva para avance y acción principal; no se usa como decoración.

## Tipografía

- Headline y body: IBM Plex Sans. Datos tipo tablero (estados, horas, códigos, puntajes): IBM Plex Mono.

| Rol | Fuente | Tamaño | Line-height | Peso |
|---|---|---|---|---|
| display (puntaje, contadores) | IBM Plex Mono | 32px | 40px | 600 |
| headline | IBM Plex Sans | 24px | 32px | 600 |
| title | IBM Plex Sans | 20px | 28px | 600 |
| body | IBM Plex Sans | 16px | 24px | 400 |
| body-sm | IBM Plex Sans | 14px | 20px | 400 |
| label | IBM Plex Sans | 12px | 16px | 500 |
| board (estado, fecha, código) | IBM Plex Mono | 12px | 16px | 500 |

- Estados del tablero en mayúsculas y Plex Mono ("DESPEGÓ", "EN VUELO"), como un panel de aeropuerto.
- Fechas relativas cortas: "hace 3 d", "mañana 10:00".

## Forma y espacio

- Radio: 14px en tarjetas, 999px en chips y botones de píldora.
- Tarjeta de embarque: tarjeta con un corte perforado (línea punteada y muescas laterales) que separa la oferta del estado.
- Espaciado base de 4px; márgenes laterales de 16px.
- Objetivos táctiles de al menos 48 dp.
- Elevación por tono (surface → surface-high), sin sombras duras.

## Componentes clave

| Componente | Descripción |
|---|---|
| JobCard | Oferta en el feed: empresa, puesto, salario, zona horaria, fuente y MatchScore. Swipe derecha = Guardar, izquierda = Descartar, con botones equivalentes para accesibilidad. |
| MatchScore | Puntaje grande en Plex Mono con su explicación en chips: "Python ✓", "Remoto LATAM ✓", "Senior ✗". |
| RemoteBadge | "Remoto LATAM", "Remoto global" o "Solo EE. UU." (este último en warning). |
| DepartureRow | Fila del tablero de postulaciones: empresa, puesto, estado en Plex Mono con su color e ícono, y "hace N d". |
| BoardingPass | Detalle de una postulación con estilo tarjeta de embarque: oferta arriba, estado y próxima acción abajo del corte. |
| FlightTimeline | Línea de tiempo vertical de la postulación: guardada, postulada, confirmación, entrevista, respuesta; cada evento con su fecha y origen (manual o email). |
| DailyBrief | Resumen del día: "5 ofertas nuevas sobre 80 %", follow-ups pendientes y entrevistas próximas. |

## Pantallas clave

1. **Feed**: DailyBrief arriba, pila de JobCards para triage.
2. **Detalle de oferta**: descripción, MatchScore explicado, RemoteBadge y botones "Postular" y "Registrar postulación".
3. **Postulaciones**: tablero estilo "Departures" con DepartureRows, filtrable por estado.
4. **Detalle de postulación**: BoardingPass y FlightTimeline, con la acción "Hacer seguimiento".
