# Roadmap

## Principios

- **Lo riesgoso primero**: el correo entrante y el deploy se resuelven en la Fase 0, antes de construir features encima.
- **Cada fase termina usable**: al cerrar una fase, la app se usa de verdad en la búsqueda de trabajo durante al menos una semana antes de seguir.
- **Sin IA primero**: todo funciona por reglas; la IA (BYOK) solo mejora lo que ya funciona.
- **Para mí primero, público después**: las fases 0 a 5 se usan con mi cuenta; la apertura al público es una fase aparte, pero los datos siempre se aíslan por usuario desde el inicio.
- **Unidades pequeñas y verificadas** (ODD): cada tarea con sus tests y su documentación; tareas y ADR en FunWork.

## Fase 0 — Cimientos

Objetivo: una app que inicia sesión y una API desplegada que recibe un email reenviado y lo asocia al usuario correcto.

- Repos `landed` (Flutter) y `landed-api` (desde `fastapi-starter-kit`) con CI de lint y tests.
- Auth con JWT y refresh token rotativo; alta del usuario por CLI (el registro público llega en la Fase 6).
- Dirección de correo entrante por usuario y webhook que guarda cada email recibido.
- Servicio `scheduler` corriendo en el servidor.
- Deploy en el VPS detrás de Caddy, con backups de PostgreSQL y el servicio de correo entrante configurado.

**Listo cuando**: reenvío un email desde mi Gmail a mi dirección de Landed y aparece guardado en la API, asociado a mi usuario.

## Fase 1 — Feed de ofertas

Objetivo: dejar de revisar plataformas una por una.

- Perfil y filtros: stack, seniority, zona horaria, salario mínimo e idiomas.
- Fuentes: dos agregadores remotos (por ejemplo Remotive y Remote OK) y bolsas de Greenhouse y Lever de una lista de empresas.
- Normalización y eliminación de duplicados entre fuentes.
- Puntaje de compatibilidad por reglas y filtro "remoto de verdad".
- Feed en la app ordenado por puntaje, con el enlace a la oferta original.

**Listo cuando**: durante una semana reviso solo Landed y encuentro ofertas útiles sin abrir otras plataformas.

## Fase 2 — Postulaciones y seguimiento

Objetivo: que ninguna postulación se pierda.

- Postulación manual: registrar una postulación desde una oferta del feed o cargada a mano.
- Tablero de estados: guardada, postulada, en proceso, entrevista, oferta, rechazada.
- Clasificación de emails reenviados por reglas: confirmación, rechazo, entrevista; actualiza el estado solo.
- Extracción de ofertas desde alertas de LinkedIn e Indeed reenviadas.
- Guía en la app para crear el filtro de reenvío en Gmail.

**Listo cuando**: mis postulaciones reales cambian de estado solas al llegar las respuestas por email.

## Fase 3 — Avisos

- Resumen diario con las mejores ofertas (notificación push).
- Recordatorios de follow-up para postulaciones sin respuesta tras N días.
- Aviso inmediato cuando llega una invitación a entrevista.

## Fase 4 — Postulación asistida

- CV y carta de presentación base del usuario, con variables por oferta (empresa, puesto).
- Ajustes de IA con BYOK: el usuario carga URL base, API key y modelo; se guardan cifrados.
- Con IA: puntaje semántico, CV y carta adaptados a cada oferta y clasificación de emails ambiguos.
- Siempre con revisión antes de postular; nunca envío automático.

## Fase 5 — Métricas

- Embudo: postulaciones → respuestas → entrevistas → ofertas.
- Tasa de respuesta por fuente y por tipo de oferta.

## Fase 6 — Apertura al público (opcional)

Se decide al cerrar la Fase 5, según el uso real.

- Registro público con verificación de email y límite de intentos.
- Onboarding: perfil, filtros y filtro de reenvío paso a paso.
- Privacidad: política, exportar y borrar la cuenta con todos sus datos.
- Límites por usuario en el worker para controlar costos del servidor.

## Integraciones (opcional)

- LifeForge: horas de búsqueda y entrevistas como avance de la meta "conseguir trabajo".
- Más fuentes (Ashby, We Work Remotely, Himalayas) según qué tan útiles resulten las primeras.

## Referencias externas

- Starter de la API: `~/Work/fastapi-starter-kit`.
- Patrón del scheduler: `~/Work/ahorra-api`.
- Infraestructura de deploy y proxy Caddy: `~/Work/funwork/docs/01-architecture.md`.
- ADR y tareas: FunWork, proyecto Landed (id 4).
