# Visión

> *"Stop searching. Start landing."*

## Qué es

Landed es una app de teléfono para **buscar trabajo remoto sin perder el día en eso**. Reúne las ofertas de muchas plataformas, muestra solo las que encajan con mi perfil y mis filtros, me asiste para postular y sigue cada postulación leyendo mi email.

**Por qué el nombre:** el objetivo no es buscar, es *aterrizar* el trabajo. El nombre habla del resultado, no del proceso.

## Problema

Buscar trabajo remoto tiene cuatro dolores:

1. **Descubrir:** las ofertas están repartidas en muchas plataformas y hay que revisarlas una por una.
2. **Filtrar:** la mayoría no aplica (otro stack, otra seniority, "remoto" solo para un país).
3. **Postular:** cada plataforma pide su perfil, su CV y su carta de presentación.
4. **Seguir:** saber a dónde postulé, quién respondió y a quién hacerle seguimiento.

| Herramienta | Resuelve | Le falta |
|---|---|---|
| Teal / Huntr | Seguimiento y CV adaptado | No buscan ofertas; carga manual |
| Simplify | Autocompletar postulaciones | Extensión de escritorio, sin búsqueda central |
| Jobright.ai | Matching con IA | Centrado en EE. UU., poco remoto LATAM |
| LazyApply / AIApply | Postulación masiva automática | Postulaciones genéricas, riesgo de baneo |
| Remote OK, WWR, Remotive, Himalayas | Ofertas remotas | Cada uno aislado, sin seguimiento |

Nadie junta descubrir + filtrar por perfil + seguir automáticamente desde el email, pensado para remoto desde LATAM.

## Usuario objetivo

Nace para uso propio (un desarrollador que busca trabajo remoto desde LATAM), pero se diseña para abrirse al público: cuentas de usuario, datos aislados por usuario y ningún costo que el dueño pague por todos.

## Fuentes de ofertas (solo vías legales)

- Agregadores remotos con API o RSS: Remotive, Remote OK, We Work Remotely, Himalayas, Arbeitnow.
- Bolsas de empresas en Greenhouse, Lever y Ashby (APIs públicas por empresa).
- Alertas por email de LinkedIn e Indeed, que el usuario reenvía a Landed. Ninguna de las dos ofrece API pública de búsqueda y su scraping está prohibido por sus términos.

## Módulos (propuestos)

| Módulo | Propósito |
|---|---|
| Perfil y filtros | Stack, seniority, zona horaria, salario, idiomas, CV base. |
| Feed de ofertas | Ofertas de todas las fuentes, sin duplicados, con puntaje de compatibilidad. |
| Filtro "remoto de verdad" | Descarta ofertas remotas restringidas a un país. |
| Resumen diario | Una notificación con las mejores ofertas del día. |
| Postulación asistida | CV y carta adaptados a cada oferta; revisión antes de enviar. Con IA si el usuario trae su propia API key; sin ella, CV y carta base. |
| Postulación manual | Registrar postulaciones hechas por mi cuenta en cualquier plataforma. |
| Seguimiento por email | Cada usuario tiene una dirección propia de Landed y reenvía allí, con un filtro de su correo, las alertas y las respuestas de empresas. Landed detecta confirmaciones, rechazos y entrevistas. |
| Recordatorios | Aviso de follow-up cuando una postulación no tiene respuesta. |
| Métricas del embudo | Postulaciones → respuestas → entrevistas → ofertas. |

## Objetivos

- [ ] Revisar todas las fuentes en un solo lugar, en minutos por día.
- [ ] Ver solo ofertas con alta compatibilidad.
- [ ] Que ninguna postulación quede sin seguimiento.

## Fuera de alcance

- Scraping de plataformas que lo prohíben (LinkedIn, Indeed).
- Postulación masiva automática sin revisión.
- Integración con LifeForge, Finance y FunWork en el MVP (opcional, más adelante).
- Leer el buzón del usuario con la API de Gmail (exige verificación y auditoría anual de Google para apps públicas).
- Pagar IA para todos los usuarios: cada uno trae su propia API key (opcional).

## Visión a largo plazo

Integrarse de forma opcional con LifeForge (horas de búsqueda y entrevistas como avance de la meta "conseguir trabajo").
