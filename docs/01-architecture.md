# Arquitectura

> Propuesta inicial. Las decisiones viven como ADR en FunWork (proyecto Landed, id 4).

## Stack

- **App móvil**: Flutter (Android primero) con Riverpod, como LifeForge y Finance.
- **API**: `landed-api`, repositorio aparte creado desde `fastapi-starter-kit` (FastAPI, PostgreSQL, SQLAlchemy async, Alembic, JWT con refresh token rotativo, Docker).
- **Worker programado**: un servicio `scheduler` en el mismo repo de la API, con el patrón de `ahorra-api`. Corre sin que la app esté abierta.
- **Correo entrante**: cada usuario tiene una dirección propia (por ejemplo `usuario.8f3k@in.<dominio>`). Un servicio de correo entrante (Cloudflare Email Routing, Postmark o SendGrid) entrega cada email a un webhook de la API.
- **IA (opcional, BYOK)**: puerto `AIProvider` con un adaptador compatible con la API de OpenAI (URL base, API key y modelo). Cubre Groq, OpenRouter, Gemini, DeepSeek y Ollama local. Cada usuario trae su key o no usa IA.
- **Deploy**: VPS propio con Docker, detrás del proxy Caddy compartido.

## Componentes

| Pieza | Responsabilidad |
|---|---|
| App | Perfil y filtros, feed de ofertas, postulaciones (asistida y manual), seguimiento, notificaciones y guía para crear el filtro de reenvío. |
| API | Auth y registro de usuarios, perfil, ofertas, postulaciones, keys de IA cifradas y webhook de correo entrante. |
| Worker: fuentes | Cada pocas horas trae ofertas de agregadores remotos (API/RSS) y de bolsas Greenhouse, Lever y Ashby; normaliza y elimina duplicados. |
| Worker: correo | Procesa los emails reenviados: extrae ofertas de alertas de LinkedIn e Indeed y detecta confirmaciones, rechazos y entrevistas para actualizar postulaciones. |
| Worker: matching | Calcula el puntaje de compatibilidad por usuario (reglas siempre; IA si hay key) y aplica el filtro "remoto de verdad". |
| Worker: avisos | Resumen diario de mejores ofertas y recordatorios de seguimiento. |

## Convenciones críticas

- Landed funciona completo sin IA: el puntaje por reglas, el CV y la carta base, y la clasificación de emails por reglas son el camino principal; la IA solo los mejora.
- Las API keys de IA se guardan cifradas en la base, nunca se devuelven a la app y solo las usa el worker.
- Toda consulta filtra por usuario: los datos de un usuario nunca son visibles para otro.
- Landed no pide acceso al buzón del usuario: solo recibe lo que el usuario reenvía.
- Solo fuentes legales: sin scraping de plataformas que lo prohíben.
- El worker tolera fallas de una fuente o límites de cuota de la IA sin detener el resto.

## Decisiones

| ADR (FunWork) | Decisión |
|---|---|
| ADR-001 Stack | Flutter + `landed-api` desde el starter kit + worker `scheduler`. |
| ADR-002 Correo por reenvío | Dirección propia por usuario en vez de la API de Gmail, para todos (incluido el dueño). |
| ADR-003 IA opcional con BYOK | Cada usuario trae su API key; la app funciona sin IA. |
