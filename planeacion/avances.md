# Avances del Proyecto — Football First (Fase 1)

> Contexto persistente entre sesiones: el "cerebro" del proyecto, el resumen que
> reemplaza la memoria de la sesión anterior. Corto y factual.
> Se lee junto con `planeacion/contexto.md` (arquitectura completa) al iniciar cada sesión.

## Protocolo de sesión (ritual de inicio y cierre)

En Claude Code **no hay memoria entre sesiones**, así que este protocolo es obligatorio.

**Al INICIAR una sesión:**
1. Claude lee `planeacion/contexto.md` + este archivo (incluida §10b "Intentos fallidos — no
   repetir") y confirma dónde se quedó.
2. No se codea hasta acordar el enfoque con Gerardo (Regla 0 de la metodología).

**Al FINALIZAR una sesión:**
1. Claude regenera este archivo (hecho, decisiones, reglas técnicas nuevas, próximos pasos).
2. Se guarda el archivo.
3. Rutina de cierre Git: `git add . && git commit -m "Sesión N: ..." && git push`.
4. La sesión no se cierra hasta que `git push` terminó OK.

**Última actualización:** 2026-11-30 (Sesión 22, cierre): semis de Toluca (liguilla Liga MX) — no aparecían (cruce creado
en SportMonks después del cron) y después con hora de relleno → **2ª sync diaria de SportMonks 12:30 UY (0051)** y **hora fijada
a mano que la sync respeta (0052)**, ambas aplicadas, deployadas y verificadas. Manual de operación actualizado al 30/11 (HTML,
PDF y artifact https://claude.ai/artifact/98QHDgkndyanqfMaLCFnRX). Detalle al final de §5.
**📌 PRÓXIMA SESIÓN:** (1) verificar la 1ª corrida del mediodía (2026-12-01 15:30 UTC) en `sincronizaciones`; (2) semis
de Toluca: si SportMonks ya publicó el horario oficial, `hora_fijada_a_mano` debería estar en `false`; (3) si Toluca pasa
a la final (después del 6/12): que el partido entre y con hora real (si trae hora de relleno 00:00 UTC, corregir con el
`update` documentado en 0052); (4) `npm run tipos:db` (columna nueva de 0052); (5) siguen: carpeta `escudos/`, QA de tickets
con Maxi y Pedro, clave de `alexis`, fuente para copas chicas, PUNTOS DE CIERRE.
**Antes:** 2026-11-06 (Sesión 21, cierre): **suspender / reactivar jugadores (0049)** — EN PRODUCCIÓN (ver §5,
última entrada). Usuario nuevo `gerardo` (Admin). Perfil de `alexis` renombrado a "Alexis Agustín".
**📌 PRÓXIMA SESIÓN:** (1) ~~suspender a Rodrigo Aguirre~~ hecho por Gerardo 2026-11-06 20:12 y verificado; (2) QA pendiente de tickets generales (0047) y de 0045/0046 con Maxi y Pedro; (3) `alexis`: la clave demo ya no anda —
si Alexis no la recuerda, ponerle una nueva y pasársela a Gerardo; (4) PUNTOS DE CIERRE de abajo; (5) borrar la carpeta
`escudos/` (son los originales del 8/10; las versiones finales están en `public/escudos/`, commit `5a42454`).
**Antes:** 2026-10-28 (Sesión 20, cierre): **aviso de seguridad de `perfiles_publicos` resuelto (0048)** + **tickets generales sin jugador (0047)** — EN PRODUCCIÓN (push `22a3606`,
deploy Vercel `success`, smoke OK). Solo falta el QA de Gerardo con Maxi y Pedro (ver §5, última entrada).
**📌 PRÓXIMA SESIÓN:** (0) qué hacer con la cuenta `alexis` (perfil llamado "Felipe Merola"; ver §5, última entrada); (1) resultado del QA de tickets generales (y el pendiente de 0045/0046); (2) seguir con los PUNTOS DE
CIERRE de abajo; (3) decidir qué hacer con la carpeta `escudos/` (5 PNG originales sin commitear desde hace varias sesiones).
**Antes:** 2026-10-27 (Sesión 19): **el Diseñador también crea tickets (0045) + columna "Lo pidió" en el
conteo (0046)** — en producción, migraciones verificadas; falta solo el QA de Gerardo con Maxi/Pedro (ver §5, última entrada).
**Antes:** 2026-10-09 (Sesiones 17–18, 05/10 y 08–09/10). **Todo en producción y con QA de Gerardo:**
tarjeta flotante del calendario, casilla Cancelado con motivo + señal ⚡ Último momento (0040), amistosos de ESPN + escudos
(0041–0043, ya no queda ningún club sin escudo), campanita de avisos, cierre de sesión a las 12 h, conteo mensual de
diseños (0044, `/conteo`), escudos del panel del partido, manual de operación (borrador + PDF).
**📌 MAÑANA (2026-10-10):**
1. Botón "Ver detalle" del recuadro del conteo pegado a los totales (hoy queda al otro extremo: `.cnt__ver`).
2. **Idea a proponer a la agencia: sección de Noticias de los equipos** (pedido de Gerardo 2026-10-09). Pensar una
   versión sencilla. Punto de partida a evaluar: ESPN (gratis, la fuente que ya usamos) tiene noticias por liga/equipo
   (`site.api.espn.com/apis/site/v2/sports/soccer/<liga>/news?team=<id>`): titular, bajada, foto, fecha y link a la nota.
   Propuesta tentativa: una pestaña o bloque "Noticias" con las últimas 5–10 notas de los clubes de los representados,
   filtrable por jugador/club, refrescada 1 vez por día con la misma sync de ESPN, sin escribir notas propias. A
   verificar: idioma (ESPN en inglés vs ESPN Deportes en español), si cubre Arabia/Bélgica/Uruguay, y derechos de uso
   (mostrar solo titular + link, no el texto completo).
**⏸ EN ESPERA:** (a) agencia: ¿el conteo va por fecha del partido o por día en que se completó? (Uruguay vs India: partido
6/10, completado 5/10); (b) ~~soporte de API-Football~~ **✅ REACTIVADA: todas las corridas OK desde el 2026-10-10** (verificado 2026-10-16,
`GET /status` sin errores; la campanita ya no debería mostrar sus avisos). Plan B descartado. **Plan B** si no contestan en unos días: apagar las 2 syncs de API-Football y sacar sus avisos de
la campanita (ESPN ya trae casi todo; se pierden copas chicas, estadísticas de copa y algunos amistosos); (c) socio de
Gerardo: comentarios del manual + canal/horario de contacto de Mazdesign; (d) Gerardo prueba en el celular el cierre a
las 12 h.
**PUNTOS DE CIERRE:** recuperar contraseña (falta el correo remitente y si el login pasa a mail); auditorías de cierre
(seguridad + SEO, con la revisión con agentes); borrar la cuenta de Prueba (Alexis); actualizar el manual cuando esté
"¿Olvidaste tu contraseña?"; pendientes chicos de las revisiones del 30/09 (partido suspendido → vencido, RPC viejos de
tickets, etc.) y del 05/10 (marca de Completado que se pierde si ESPN trae después un partido que vino por API-Football).
**Antes (Sesión 16, 2026-10-01):** punto 6 — fechas del Excel de la agencia en producción,
migraciones 0036–0039 aplicadas y verificadas; Abel 6/8; fix de años bisiestos. **Próxima sesión** (después del
reset del límite semanal de Gerardo, ~2026-10-03): revisión con agentes → SOLO en las auditorías de cierre
(decidido por Gerardo 2026-10-01); pendientes chicos de las revisiones del 30/09 (prioridad: partido suspendido → vencido);
auditorías de cierre. En espera: correo de la agencia (recuperar contraseña + aviso por mail).)
**Sesión 12 (2026-09-28): login de los 4 usuarios + blindaje de
seguridad. Primer cambio pedido por la agencia; mañana llega el documento con el resto.
Registro público de Auth estaba ENCENDIDO en prod — Gerardo lo apagó. Migración `0024`
aplicada. 23 tests de seguridad + 130 unitarios en verde. **Desplegado y verificado en prod.**
Recuperar contraseña: en espera — Gerardo averigua el correo de la agencia, ver §5.)
**⏰ FECHA LÍMITE DEL PROYECTO: ~2026-10-04** (Gerardo, 2026-09-24). La agencia está juntando los
requerimientos finales por escrito (botones extra, botón de copiar, cambios de roles — nada
fijo aún); cuando lleguen se hacen uno a uno para cerrar el proyecto antes de esa fecha.
**Sesión 9 — resumen previo** (2026-09-16: migración completa a SportMonks para las 5 ligas domésticas de Match Day, en producción — fixtures + convocatoria real + estadísticas + temporada real, y 7 bugs/huecos encontrados probando en vivo, todos arreglados. Queda 1 migración de limpieza pendiente que corra Gerardo — ver abajo y §5.)
**Sesión 9 (2026-09-16):** **Migración a SportMonks completa y en producción** para las 5 ligas
domésticas de Match Day (Arabia/Liga MX/Brasil/Chile/Bélgica) — reemplaza a ESPN (cron apagado,
código intacto por si hace falta volver) y deja de duplicar con API-Football (que sigue con
copas/continentales de los mismos 6 clubes). Nueva función `sync-partidos-sportmonks`
(`_shared/sportmonks.ts` + `sportmonks-partido.ts` + `sportmonks-sync-db.ts`, compartido con
`scripts/backfill-historico-sportmonks.mjs`) trae fixtures + convocatoria real + estadísticas
(goles/asistencias/tarjetas/minutos/rating) en 1-2 llamados por club — cierra gaps que ni
API-Football free ni ESPN pudieron dar nunca. **Temporada real** en vez de año calendario
(`temporada_actual` agrupa por `season_id` real; Liga MX muestra "Apertura"/"Clausura" según el
mes de arranque, el resto "Temporada AAAA-AAAA" si la temporada cruza el año calendario).
Migraciones `0015`-`0021` (`0019`, limpieza de 117 partidos duplicados de ESPN/API-Football en
esas 5 ligas, **queda pendiente que Gerardo la corra** — tiene un `DELETE`, bloqueado para
Claude por el auto-mode: `npm run migracion supabase/migrations/0019_limpiar_duplicados_ligas_sportmonks.sql`).
**7 hallazgos probando en vivo con Gerardo, todos arreglados y desplegados:** jugadores de
Contenido colados en `/partidos` (0017) · escudos de rivales faltantes/recortados por un
clip-path pensado solo para el fallback de iniciales · estadísticas de temporada vacías (la
ventana de sync no llegaba a los partidos ya jugados) · esa misma ventana amplia reventando el
límite de 150s del Edge Function (arreglado separando cron diario de un backfill histórico
local) · fichaje/debut faltante de 5 jugadores de Contenido (cargados del Excel + confirmación
de Gerardo). 21 commits, 120 tests, build+lint OK en cada paso — detalle completo en §4/§5.
**Pendiente para la próxima sesión:** ~~migración `0019`~~ (aplicada en Sesión 11), ~~carrera completa de los 5
de Contenido~~ (hecho en Sesión 11), auditorías de seguridad y SEO (fin de proyecto, ver §5).
**⚠️ ALCANCE DE FASE 1 EN CONGELAMIENTO** (Sesión 7): no se codea funcionalidad nueva hasta que la agencia entregue la lista definitiva de Fase 1. Ver §5.
**Estado general:** **Fase 1 en producción**: `https://first-football-web.vercel.app`. 3 vistas
con datos reales (`partidos`, `calendario`, `jugadores`) + panel lateral (partido / jugador /
perfil) + buscador ⌘K + toggle de tema. Auth, RLS, **4 Edge Functions + cron**, motor de hitos
(0 hoy). Migraciones hasta `0012`. QA de producción OK (incl. mobile 390px, 0 errores).
**Feedback de la agencia resuelto y desplegado:** hero "Variante A" (identidad izq. / horas +
sede der.) · **hora local de la sede en TODO partido** (derivada del país de la competencia →
`_shared/zona-pais.ts` + `GET /venues`; `sync-partidos` ya no pisa con NULL datos que ya tenía).
**`sync-fixtures-espn` DESPLEGADO (Sesión 5):** trae la temporada doméstica completa desde el
*core* API de ESPN (gratis) → "próximos partidos" pasa de ~3 días a toda la temporada (verificado
en prod: 100+ partidos hasta may-2027). Cron diario 03:30 UTC. Vistas `proximos_partidos` y
`agenda_anual` de-duplicadas por (jugador, día_uy, con_selección), prefiriendo API-Football.
Es un PUENTE hasta API-Football Pro; todo aditivo y reversible.
**Falta (post-lanzamiento):** Lighthouse formal en warm; rotar
`SUPABASE_SERVICE_ROLE_KEY` + `SUPABASE_DB_PASSWORD`; fotos definitivas de jugadores;
estadísticas de jugador vía FBref/Transfermarkt cuando la agencia las pida; toast de tema.
**Sesión 7 (2026-09-10):** **2º calendario ("Calendario General")** para el servicio de
contenido de la agencia + rótulo de la vista actual a **"Match Day"**. Spec y plan escritos y
aprobados (`planeacion/specs/` y `planeacion/plans/2026-09-10-calendario-general.md`),
**implementado por subagentes** (13 commits, `7999aad`…`86ac083`). Migración `0014` (2 banderas
`jugadores.servicio_match_day`/`servicio_contenido` + guardia en `agenda_anual` + vista nueva
`agenda_contenido`). Ruta `/calendario-general` (reusa `<Calendario>`/`<NotasAgenda>` con
`agenda_contenido`). Ficha **slim** para jugadores de solo-contenido (panel + endpoint
`/api/paneles/jugador-contenido` + branch en la ruta SSR). **7 jugadores + 4 clubes nuevos**
cargados (`seed-jugadores-contenido.mjs` + `enriquecer-jugadores-contenido.mjs`), badge
"Contenido" en grilla y buscador. Nav de 4 ítems. **Match Day intacto:** gate (diff del set de
eventos de `agenda_anual`) vacío antes/después de la migración y del seed. 94 tests, build +
lint OK. Review multi-agente (incl. whole-branch con opus) + fix wave aplicado. **Pendiente:**
`git push` → deploy Vercel, QA de navegador, y decisión sobre el bug de proyección leap-year
(`0015`, ver §5/§6). Detalle en §4 y §5.
**Sesión 6 (2026-09-08):** ronda de 9 mejoras de UI/UX de la agencia, en `main` (commits
`6847849`…). **A–I hechos y verificados:** sin "Fase 1" en la cabecera · sin `⌘K` en Buscar ·
píldora negra del pie eliminada · icono de tema invertido (claro→luna, oscuro→sol) · ✕ para
cerrar el buscador · 2 escudos por resultado en el buscador · nacionalidad (no país del club
repetido) en la tarjeta del jugador · partidos pasados fuera de "próximos" · **I: agrupar por
día de la sede + marca `+1` estilo vuelos** (migración `0013` aplicada, tipos regenerados).
**Feedback de revisión resuelto:** escudos también en el hero; línea de ronda oculta cuando no
hay dato (ESPN no trae matchday). **Escudos de clubes cargados:** 84/84 (`seed-escudos.mjs`,
hotlink al CDN + Al Faisaly a mano). 90 tests, build + lint OK. Detalle en §4 y §5.

### Fuentes de datos: qué sale de cada API (referencia rápida, Sesión 9)

| Dato | SportMonks (pago, 5 ligas domésticas) | API-Football (free, copas/continentales) | ESPN (retirado 2026-09-16) | Manual (Excel) |
|---|---|---|---|---|
| Calendario de temporada completa | ✅ pasado + futuro, 1-2 llamados/club | ⚠️ solo ventana ~3-5 días | ✅ (lo que traía antes de retirarse) | — |
| Convocatoria (titular/suplente) | ✅ real, ~1h antes del partido (`lineups`) | ❌ nunca de forma confiable | ❌ nunca | — |
| Estadísticas por partido (min/goles/asist/tarjetas/rating) | ✅ (`lineups.details` + `events`) | ⚠️ solo si el fixture cae en su ventana corta | ❌ nunca | — |
| Escudos de club | ✅ (`image_path`, cualquier rival) | ✅ (`media.api-sports.io`) | ✅ (`a.espncdn.com`) | 1 caso a mano (Al Faisaly) |
| Fotos de jugador | ⚠️ sí, pero genéricas — sin uniforme, solo cara (probado 2026-09-16, no se usa) | ⚠️ igual de genéricas (así están los de Contenido hoy) | — | ✅ las 6 de Match Day, curadas (600×800, con camiseta) |
| Traspasos / cambio de club | — | ⚠️ existe (`/transfers`) pero puede estar desactualizado | — | — |
| Fecha de nacimiento | — | — | — | ✅ siempre |
| Fecha de debut profesional / selección | — | — | — | ✅ siempre (ninguna API lo da) |
| Fecha de fichaje al club actual | — | — | — | ✅ siempre |
| Carrera histórica (partidos/goles/asistencias totales) | — | — | — | ✅ (Transfermarkt, hoja "Hitos") |
| Temporada real (Apertura/Clausura, season_id) | ✅ (`season_id`, aunque el `name` no distingue el torneo) | ❌ no tiene ese concepto | ❌ | — |

**Resumen:** SportMonks es la única fuente que da convocatoria y estadísticas confiables — por
eso quedó como dueña exclusiva de las 5 ligas domésticas. API-Football sigue siendo necesaria
para copas/continentales (SportMonks Starter no las cubre). Fechas de nacimiento/debut/fichaje
y carrera histórica son y seguirán siendo 100% manuales — ninguna API las da.

---

## 1. Descripción breve del proyecto

Plataforma web interna para una agencia de representación de futbolistas (~4 usuarios,
opera en hora de Uruguay). Sirve para seguir partidos (fixture, resultados, horarios),
ver trayectorias y estadísticas por jugador, y anticipar hitos (partido 50, gol 25,
cumpleaños, aniversarios de club/contrato). Fase 2 (no ahora): CRM de artes con flujo
diseñador → Community Manager.

## 2. Stack técnico

- **Frontend:** Next.js 14+ (App Router) + TypeScript + React. Deploy en Vercel (free).
- **Estilos:** CSS de `demo-fase1.html` SIN modificar → `styles/tokens.css` + `styles/demo.css`.
  Sin Tailwind, sin CSS-in-JS. Nunca renombrar una clase de la demo.
- **Backend / BD / Auth / Storage:** Supabase (free) — Postgres + Auth + Storage +
  Edge Functions (Deno/TS) + `pg_cron` + `pg_net`.
- **Datos deportivos:** API-Football (api-sports.io), plan Pro (~USD 19). Cascada de
  respaldo gratis: ESPN (no oficial) → TheSportsDB/Wikidata. Datos manuales vía Excel.
- **Fechas/horas:** Luxon + zonas IANA. Prohibido `date-fns` con offsets fijos.
- **Tipos:** `supabase gen types typescript` → `lib/supabase/tipos-db.ts` (regenerar tras cada migración).
- **Presupuesto:** Supabase 0 + Vercel 0 + API-Football ~19. Tope acordado 20–30 USD/mes.

## 3. Estructura de archivos clave

| Archivo / carpeta | Función | Estado |
|---|---|---|
| `planeacion/contexto.md` | Arquitectura completa Fase 1 (fuente de verdad) | ✅ existe |
| `planeacion/avances.md` | Este archivo — bitácora entre sesiones | ✅ |
| `planeacion/arquitectura-fase1.html` | Documento para la agencia (artifact) | ✅ existe |
| `planeacion/sistema-diseno.md` | Sistema de diseño derivado 1:1 de la demo | ✅ creado S1 |
| `planeacion/alcance-funcionalidades.md` | Alcance Fase 1 y Fase 2 (20 func. MVP + criterios) | ✅ creado S1 |
| `planeacion/demo-fase1.html` | UI/UX cerrada, fuente de todo el CSS (UTF-8, ~83 KB, 1229 líneas) | ✅ en el repo |
| `styles/tokens.css` | `:root` + `[data-theme="dark"]` de la demo (líneas 11–39), intacto | ✅ extraído S1 |
| `styles/demo.css` | Resto del `<style>` de la demo (líneas 40–411), intacto | ✅ extraído S1 |
| `supabase/migrations/0001_esquema_inicial.sql` | Enums + 11 tablas dominio + CRM F2 (solo estructura) + RLS + vistas `proximos_partidos` / `agenda_anual` + seed `escalas_hito` + jobs `pg_cron` comentados | ✅ **APLICADA** en Supabase (PG17) y verificada |
| `.env.local` | Secretos: URL + anon + service_role + DB password de Supabase | ✅ creado — **gitignored**, nunca se sube |
| `scripts/aplicar-migracion.mjs` | Runner de migraciones (conexión directa `pg`, lee `.env.local`) | ✅ `npm run migracion <archivo.sql>` |
| `lib/supabase/tipos-db.ts` | Tipos generados de la BD | ✅ generado S1 |
| `middleware.ts` | Refresca la sesión en cookies + redirige `/login`↔rutas privadas | ✅ creado S2 |
| `app/layout.tsx` | HTML/body, CSS, fuentes por `<link>`, `<symbol id="ff">` | ✅ |
| `app/(app)/layout.tsx` | Shell `.app on` + `BarraSuperior` + overlays (velo/panel/toast) + **guard de sesión server-side** | ✅ guard S2 |
| `app/(app)/partidos/page.tsx` | Vista `partidos` **conectada a datos reales**: hero, KPIs, filtros, lista agrupada por día | ✅ conectada S2 |
| `app/(app)/calendario/page.tsx` | Vista: esqueleto con clases de la demo (`Calendario` la llena) | ✅ conectada S3 |
| `app/(app)/jugadores/page.tsx` + `jugadores/[jugadorId]/page.tsx` | Grilla del plantel + ficha SSR, con datos reales y motor de hitos | ✅ conectadas S4 |
| `supabase/migrations/0007_temporada_actual.sql` | Vista `temporada_actual` (año calendario en curso, solo club) | ✅ aplicada S4 |
| `lib/jugadores/datos-contenido.ts` (+ `.test.ts`) | `datosParaContenido` — edad/años en club/años carrera/cumpleaños, puro, 8 tests | ✅ creado S4 |
| `lib/repositorios/repositorio-jugadores.ts` | `RepositorioJugadoresSupabase`: `listar` / `obtener` (guarda UUID) / `temporadaActual` | ✅ creado S4 |
| `components/jugadores/{GrillaPlantel,FichaJugador}.tsx` | Grilla `.jug` (Client, abre el panel) + cuerpo de la ficha (render puro, lo reusa el panel) | ✅ creados S4 |
| `lib/paneles/use-panel.ts` | Hook `usePanel`: estado del panel en la URL (`?panel=…&id=…`), `abrir`/`cerrar` | ✅ creado S4 |
| `lib/paneles/detalle-partido.ts` (+ `.test.ts`) | `plegarDetallePartido` — 1-2 filas de la vista → una forma, resuelve el caso derby. 8 tests | ✅ creado S4 |
| `lib/paneles/cargar-detalle-partido.ts` · `lib/jugadores/cargar-ficha.ts` | Bundles que comparten las rutas SSR y los endpoints `/api/paneles/*` | ✅ creados S4 |
| `components/paneles/{PanelLateral,PanelPartido,PanelJugador}.tsx` | Panel lateral (shell + foco + fetch) + cuerpos de partido/jugador | ✅ creados S4 |
| `app/api/paneles/{jugador,partido}/route.ts` | Endpoints JSON del panel (cliente SSR → RLS), 404 si no existe | ✅ creados S4 |
| `lib/buscador/indexar.ts` (+ `.test.ts`) | `buscar` — filtro sin acentos sobre plantel + partidos, puro, 8 tests | ✅ creado S4 |
| `components/buscador/Buscador.tsx` · `app/api/buscador/route.ts` | Modal `.busca` ⌘K (botón + modal) · endpoint de precarga | ✅ creados S4 |
| `supabase/migrations/0008_perfiles_tema.sql` · `0009_perfiles_avisos.sql` | `perfiles.tema` (claro/oscuro) · `perfiles.avisos` (jsonb) | ✅ aplicadas S4 |
| `lib/sesion/sesion-actual.ts` | `sesionActual` (`React.cache`): usuario + perfil + tema + avisos, 1 consulta. Lo usan ambos layouts y el endpoint de perfil | ✅ creado S4 |
| `components/layout/ToggleTema.tsx` | Toggle claro/oscuro; persiste en `perfiles.tema` | ✅ creado S4 |
| `lib/perfil/validar-contrasena.ts` (+ `.test.ts`) | `validarContrasena` (≥8, coinciden), puro, 5 tests | ✅ creado S4 |
| `components/paneles/PanelPerfil.tsx` · `app/api/paneles/perfil/route.ts` | Panel "Mi cuenta" (3 pestañas) · endpoint GET | ✅ creados S4 |
| `scripts/seed-fotos-jugadores.mjs` | Guarda `/jugadores/<slug>.webp` en `jugadores.foto_url`. `npm run seed:fotos` | ✅ creado y corrido S4 |
| `scripts/seed-escudos.mjs` | Llena `clubes.escudo_url`: patrón fijo del CDN del proveedor desde `id_externo` (sin API key) + mapa `MANUALES` para los que ningún CDN tiene. `npm run seed:escudos` | ✅ creado y corrido S6 (84/84 clubes) |
| `public/escudos/al-faisaly.png` | Escudo de Al Faisaly cargado a mano (ESPN no lo tiene). Lo cablea `seed-escudos.mjs` vía `MANUALES` | ✅ S6 |
| `public/jugadores/*.webp` | 6 fotos procesadas (600×800). Originales fuera del repo (`.gitignore`) | ✅ S4 |
| `lib/repositorios/repositorio-partidos.ts` | `RepositorioPartidosSupabase`: lee `proximos_partidos`, filtra `estado != 'finalizado'`, mapea a `PartidoProximo` | ✅ creado S2 |
| `lib/partidos/utilidades.ts` | `pesoPartido`, `claseTarjeta`, `filtrarPartidos`, `agruparPorDia`, `agruparPorJugador` (reglas puras, sin JSX) | ✅ creado S2 |
| `supabase/migrations/0003_motor_hitos.sql` | Columnas `jugadores.*_base` (manual) + vista `totales_jugador` (base + lo que sume la sync) | ✅ aplicada S2 |
| `supabase/migrations/0004_debut_seleccion_agenda.sql` | `jugadores.debut_seleccion` + `agenda_anual` con bloque `aniversario_seleccion` | ✅ aplicada S3 |
| `supabase/migrations/0005_cron_sync_roster.sql` | `recurso_sync` += `roster` + `pg_cron` semanal para `sync-roster` | ✅ aplicada S3 |
| `supabase/migrations/0006_cron_sync_estadisticas.sql` | `pg_cron` diario 05:00 UTC para `sync-estadisticas` | ✅ aplicada S3 |
| `supabase/functions/_shared/estadisticas.ts` (+ `.test.ts`) | Extracción pura de la línea de un jugador de `/fixtures/players` (7 tests) | ✅ creado S3 |
| `supabase/functions/sync-estadisticas/index.ts` | Edge Function: stats por partido → `estadisticas_partido` + `convocado`. **Desplegada + cron** | ✅ S3 |
| `scripts/seed-base-hitos.mjs` | Carga `jugadores.*_base` + `debut_seleccion` del Excel (corte 2026-08-29). `npm run seed:base-hitos` | ✅ creado y corrido S3 |
| `scripts/seed-datos-manuales.mjs` | Carga 6 cumpleaños + 6 fundaciones del Excel (interino del importador del .xlsx). `npm run seed:datos-manuales` | ✅ creado y corrido S3 |
| `scripts/consultar-traspasos.mjs` | Spike de solo lectura: `/transfers` + `/players/squads` + `/players/profiles` en el plan free | ✅ creado S3 |
| `scripts/desplegar-funcion.mjs` | Wrapper del CLI de Supabase para deployar una Edge Function sin Docker. `npm run deploy:funcion -- <n>` | ✅ creado S3 |
| `lib/agenda/notas-proximas.ts` (+ `.test.ts`) | "Fechas señaladas" — puro, ventana 10/7 días, 8 tests `node --test` | ✅ creado S3 |
| `lib/repositorios/repositorio-agenda.ts` | Lee `agenda_anual` filtrado a las 3 fuentes de fecha fija + ventana | ✅ creado S3 |
| `components/agenda/NotasAgenda.tsx` | Sección "Fechas señaladas" (clases `.sec`/`.hito` de la demo). En calendario y partidos | ✅ creado S3 |
| `supabase/functions/_shared/roster.ts` (+ `.test.ts`) | Detección pura de cambio de club (solo `/transfers` + guardas), 9 tests | ✅ creado S3 |
| `supabase/functions/sync-roster/index.ts` | Edge Function: cambio de club → mueve jugador + hito `traspaso`. **Desplegada + cron semanal** | ✅ S3 |
| `lib/motor-hitos/{tipos,index}.ts` | Cálculo puro de hitos (`calcularHitos`, `ordenarHitos`, `partidosConHito`) — mismo criterio que `ESCALAS`/`hitosDe()` de la demo | ✅ creado y probado S2 |
| `lib/repositorios/repositorio-hitos.ts` | `RepositorioHitosSupabase`: trae `escalas_hito` + `totales_jugador` + jugadores activos | ✅ creado S2 |
| `components/partidos/SeccionHitos.tsx` | "Se vienen los hitos" — no se renderiza si no hay ninguno (igual que la demo) | ✅ creado S2 |
| `components/partidos/{HeroPartidoDelDia,TarjetasKpi,BarraFiltros,SeccionPartidos,ListaPartidos,TarjetaPartido}.tsx` | Vista `partidos` completa sobre datos reales, con el motor de hitos ya conectado (tag "Hito", desempate del hero, filtro "Con hito" habilitado) | ✅ creados/actualizados S2 |
| `components/comunes/{Escudo,CaraJugador}.tsx` | Escudo de club / cara de jugador, con fallback a iniciales (hash de color igual a la demo) si no hay imagen o falla | ✅ creados S2 |
| `app/(auth)/login/page.tsx` + `components/auth/FormularioLogin.tsx` | Marcado `.login` de la demo + form real (`signInWithPassword`, errores humanos, botón mostrar/ocultar contraseña) | ✅ cableado S2 |
| `styles/app.css` | CSS de componentes que la demo no tenía (hoy: botón de ojo). Mismos tokens, no toca `demo.css` | ✅ creado S2 |
| `app/page.tsx` | Redirige `/` → `/partidos` | ✅ |
| `lib/fechas/zonas.ts` | `ZONA_AGENCIA`, `aInstanteUtc`, `horaEnUruguay`, `horaEnSede`, `diaEnUruguay`, `ZONAS_CARTERA` | ✅ |
| `lib/formato/valores.ts` | `mostrar(v) => v ?? 'Sin datos'`, `SIN_DATOS`, `esVacio` | ✅ |
| `lib/supabase/{cliente-navegador,cliente-servidor}.ts` | Clientes `@supabase/ssr` (anon key) | ✅ |
| `lib/repositorios/tipos.ts` | Interfaz `RepositorioPartidos` + tipo `PartidoProximo` (1:1 con columnas de `proximos_partidos`) | ✅ actualizado S2 |
| `components/comunes/Ico.tsx` · `EstadoSinDatos.tsx` | Íconos (paths de la demo, + 4 del menú de usuario S2) · componente `.sinDato` | ✅ |
| `components/layout/BarraSuperior.tsx` · `Nav.tsx` | Barra superior + nav (marca/nav OK; **menú de usuario real + cerrar sesión OK S2**; buscador/tema stub) | ✅ |
| `supabase/functions/sync-partidos/index.ts` + `_shared/{api-football,estado-partido}.ts` | Edge Function real: trae fixtures de la cartera y hace upsert en `partidos`/`partidos_jugadores`/`clubes` | ✅ **desplegada y corriendo** S2 |
| `supabase/migrations/0002_cron_sync_partidos.sql` | `pg_cron` diario (03:00 UTC) → `pg_net` → `sync-partidos`, secreto vía Vault | ✅ aplicada y probada S2 |
| `supabase/functions/sync-fixtures-espn/index.ts` + `_shared/{espn-api,espn-partido}.ts` (+ `espn-partido.test.ts`, 13 tests) | Edge Function: temporada doméstica completa desde el *core* API de ESPN → upsert en `partidos` (`proveedor_externo='espn'`). Puente a la lógica de zona/estado ya existente. | ✅ **desplegada y corriendo** S5 |
| `supabase/migrations/0011_dedup_proximos_partidos.sql` | `create or replace` de `proximos_partidos` (+`distinct on` jugador/día_uy/con_selección, prefiere API-Football) y `agenda_anual` (su bloque de partidos ahora lee de `proximos_partidos`) | ✅ aplicada S5 |
| `supabase/migrations/0012_cron_sync_fixtures_espn.sql` | `pg_cron` diario (03:30 UTC) → `pg_net` → `sync-fixtures-espn`, secreto vía Vault, timeout 300 s | ✅ aplicada y probada S5 |
| `supabase/migrations/0013_dia_local_sede.sql` | `create or replace` de `proximos_partidos` + `agenda_anual` agregando `dia_local_sede` (día civil en la sede, fallback a `dia_uy`). Aditiva, reversible. Para el punto I de la Sesión 6 | ✅ **aplicada S6** (`npm run migracion supabase/migrations/0013_… `) + `npm run tipos:db` |
| `scripts/configurar-vault-cron.mjs` | Guarda/rota `sync_functions_secret` en Supabase Vault (consulta parametrizada) | ✅ creado y corrido S2 |
| `scripts/seed-usuarios.mjs` | 4 cuentas (`service_role`), idempotente | ✅ creado y corrido S2 |
| `scripts/consultar-ligas.mjs` | Solo lectura: consulta `GET /leagues` por país + búsquedas de continentales | ✅ creado S2 |
| `scripts/seed-competencias.mjs` | Carga las 15 competencias confirmadas (upsert manual por `id_externo`, índice único parcial) | ✅ creado y corrido S2 |
| `scripts/consultar-clubes-jugadores.mjs` | Solo lectura: `GET /teams` + `GET /players/squads` para ubicar a la cartera real | ✅ creado S2 |
| `scripts/seed-clubes-jugadores.mjs` | Carga los 6 clubes + 6 jugadores reales con IDs de API-Football (upsert por `proveedor_externo`+`id_externo`) | ✅ creado y corrido S2 |
| `scripts/importar-datos-manuales.ts` | Importador del .xlsx con diff. El archivo ya llegó (S3); por ahora se usa `seed-datos-manuales.mjs` (valores fijos) | ⬜ (interino cubierto) |
| `components/paneles/PanelPerfil.tsx` | Panel "Mi cuenta" (Mi perfil / Cambiar contraseña / Notificaciones) — necesita forms de Supabase | ⬜ |

## 4. Hecho (por fecha, más reciente primero)

### 2026-09-28 — Sesión 12 (login: 4 usuarios, saludo, seguridad)

Primer cambio de la agencia (el resto llega por documento). Pedido: 3 usuarios reales + 1 de
prueba, cada uno con su sesión, clave demo que puedan cambiar, saludo por nombre, cerrar sesión,
seguridad + tests. **Decisión de Gerardo:** sin Google y sin mails reales (ámbito cerrado de 3
personas) → se mantiene el login por nombre (`felipe`, `pedro`, `maxi`, `alexis`) + `demo1234`.
- **Cuentas** (ya existían, verificadas): Felipe Merola/Administrador, Pedro Vidal/Community
  Manager, Maxi Rosales/Diseñador, Alexis Agustín/Prueba. `seed-usuarios.mjs` ahora las activa
  explícitamente y acepta `-- --reset-clave` (vuelve las 4 claves a la demo — para la entrega).
- **⚠️ Hallazgo: el registro público de Supabase Auth estaba ENCENDIDO** (`disable_signup:false`),
  pese a que `contexto.md` decía lo contrario. Con la anon key (pública) cualquiera podía
  registrarse, confirmar su mail y leer todos los datos. **Gerardo lo apagó** en el panel
  (verificado: `disable_signup:true`).
- **Migración `0024_perfiles_blindaje.sql`** (aplicada con `npm run migracion`, hoy sí hubo
  IPv6): (1) trigger `perfiles_proteger_columnas` — un usuario logueado ya NO puede cambiarse
  `cargo`/`rol`/`activo` (antes podía darse "Administrador" desde el navegador, aunque la UI
  decía que no); service_role y SQL Editor sí. (2) perfiles nuevos nacen `activo=false`
  (`handle_new_user` + default) → sin acceso a datos hasta que un admin los active.
- **Saludo** "Buenos días / Buenas tardes / Buenas noches, **Felipe**" arriba de cada vista
  (`app/(app)/layout.tsx`, hora de Uruguay, `lib/sesion/saludo.ts` + tests, `.saludo` en app.css).
- **Cambio de contraseña endurecido** (`PanelPerfil`): pide la **actual** y la verifica
  re-autenticando (Supabase no la pide en `updateUser`); la nueva debe ser distinta; al cambiarla
  cierra las sesiones de los otros dispositivos (`signOut({scope:'others'})`).
- **Headers de seguridad** (`next.config.mjs`): X-Frame-Options DENY + `frame-ancestors 'none'`,
  nosniff, Referrer-Policy, Permissions-Policy, sin `X-Powered-By`.
- **Tests:** `npm run test:seguridad` (`scripts/seguridad.test.mjs`, contra el Supabase real,
  23 casos: registro cerrado, RLS sin sesión en 8 tablas, login malo sin enumeración, 4 cuentas
  con cargo, perfil propio, no auto-cambio de cargo/activo, no editar a otro, alta inactiva,
  logout revoca el refresh token). Antes del fix: 3 fallaban (los huecos); después: 23/23.
  `npm test` 130/130, lint + build OK.
- **QA navegador** (`next start` local, login real): clave mala → "Usuario o contraseña
  incorrectos."; saludo en Partidos y Jugadores; actual incorrecta → rechazada; cambio OK y
  revertido a `demo1234`; logout → `/login` y `/partidos` sin sesión redirige. Desktop 1280 y
  mobile 390 sin scroll horizontal, 0 errores de consola. (El `ERR_ABORTED` de `/logout` en el
  reporte es el navegador cortando un 204 al navegar: el servidor respondió 204.)
- **Botones Dropbox en partidos** (pedido del Diseñador, aprobado en chat): componente
  `components/jugadores/BotonesDropbox.tsx` (extraído de `FichaJugador`) en **4 lugares**: ficha
  del jugador, panel del partido (debajo de cada "Jugador a cubrir"), tarjeta de la lista (junto
  a la cara) y hero. Abren Dropbox en pestaña nueva y **cortan la propagación** (clic y Enter)
  para no abrir el panel del partido. Datos: `RepositorioJugadores.listarLinksDropbox()` →
  `Record<jugadorId, LinksDropbox>` (objeto plano: viaja como prop y como JSON del panel); sin
  migración. **`lib/jugadores/links-dropbox.ts`** + 5 tests: `linkSeguro` solo deja pasar
  `https://` (un `javascript:`/`data:`/`http:` mal cargado queda como botón deshabilitado).
  Verificado que los 12 links actuales (6 de Match Day) son https. Nombre accesible por jugador
  ("Fotografías de Nández en Dropbox (pestaña nueva)").
- **Bug previo arreglado de paso:** en mobile, cuando el hero pasaba su `min-height`, el
  contenido subía por debajo del rótulo "Partido del día" (absoluto) y se superponían (medido:
  contenido en y=142, rótulo hasta y=174, **también sin los botones**). Fix en `app.css`:
  `.hero { padding-top: calc(clamp(26px,4vw,44px) + 52px) }` — desktop sin cambios.
- **QA navegador** (`next start` local, login real `maxi`): 86/86 tarjetas con sus 2 botones;
  clic y Enter abren Dropbox sin abrir el panel; clic en el cuerpo sí abre el panel, con los
  botones; ficha OK; hero verificado adelantando el reloj del navegador al 2/10 (hoy no hay
  partido en 3 días y el hero no se muestra); desktop 1280 + mobile 390 sin scroll horizontal,
  0 errores de consola. `npm test` 135/135, lint + build OK.
- **Eventos de Contenido en /partidos** (pedido de la agencia, diseño aprobado en chat): la
  lista mezcla, por día, los partidos (primero, por hora) y las fechas de `agenda_contenido`
  (cumpleaños, debut profesional, debut en selección, aniversario de club — los 11 de
  Contenido, que incluyen a los 6 de Match Day), de hoy al último partido cargado. Filtros:
  Todos/Hoy/Esta semana → partidos + fechas; Internacional/Con hito → solo partidos; **Fechas**
  (chip nuevo) → solo fechas. Contador "86 partidos · 24 fechas" (barra y cada día).
  Cumpleaños/debuts abren el panel del jugador; aniversario de club no es clickeable (sin
  panel de club, mismo criterio que el calendario). **`lib/partidos/fechas-contenido.ts`** (puro,
  8 tests: ventana, dedupe/orden, filtros, mezcla, textos) + `RepositorioAgenda
  .listarFechasContenido()` + `TarjetaFecha` (`.fechac` en app.css: fila liviana con borde
  punteado e ícono, distinta de `.match`). Sin migración. KPIs/hero/"Fechas señaladas" sin
  cambios. **QA contra el `npm run dev` de Gerardo** (no se compiló: tenía el dev abierto, ver
  §10b): conteos por filtro OK, orden partidos→fechas en cada día, clic en cumpleaños abre el
  panel, desktop + mobile sin scroll horizontal, 0 errores. `npm test` 143/143, lint OK,
  `tsc` sin errores nuevos.
- **Migración `0022` aplicada por Gerardo y verificada**: "Aniversario de CA Peñarol (135 años)"
  en `agenda_contenido` y `agenda_anual` (369 filas). ⚠️ Dato a revisar con la agencia: RB
  Bragantino sale "(7 años)" — su `fecha_fundacion` cargada es la del rebranding Red Bull
  (2019), no la del club original (1928).
- **🔒 Bug de seguridad del login arreglado** (existía desde Sesión 2; lo destapó el QA en prod
  durante un arranque en frío): si se enviaba el form antes de que React hidratara, el navegador
  lo mandaba por GET y la contraseña quedaba en la URL (`/login?usuario=maxi&pass=…` →
  historial y logs de Vercel). Fix en `FormularioLogin`: `method="post"` + botón "Ingresar"
  deshabilitado hasta hidratar (sin botón habilitado, Enter tampoco envía). QA contra el dev de
  Gerardo bloqueando los chunks JS: botón deshabilitado, Enter no navega, URL limpia; con JS el
  login entra normal.
- **QA en producción (deploy `ddd33c1`)**: login sin JS → botón deshabilitado, URL limpia; con
  JS entra. /partidos: "86 partidos · 24 fechas", Peñarol con "(135 años)", filtros OK, clic en
  cumpleaños abre el panel, mobile sin scroll horizontal, 0 errores. `test:seguridad` 23/23.
- **Recuperar contraseña:** en espera — Gerardo averigua el correo de la agencia / hosting.
  Opciones y plan en §5 "Recuperar contraseña".
- **Desplegado y verificado en prod** (push de Gerardo, deploy `98f82df`): headers nuevos
  activos; QA con login real (clave mala, saludo, actual incorrecta, cambio + reversión,
  logout, redirección sin sesión) OK; `npm run test:seguridad` 23/23. Los únicos 400 de
  consola son las claves incorrectas a propósito.
- **Al entregar:** `npm run seed:usuarios --
  --reset-clave` y avisar a cada uno que la cambie en "Mi cuenta → Contraseña".

### 2026-09-24 — Sesión 11 (cierre de pendientes antes del cambio de roles)

Objetivo de Gerardo: dejar la web **sin nada pendiente** antes de la próxima tanda (cambios de
roles + ajustes menores, todavía sin detallar).
- **Carrera completa de los 5 de Contenido cargada** (Aguirre, Abel Hernández, Martirena,
  Silvera, Franco Romero — cierra el "6° hallazgo" de Sesión 9). Antes se probó en vivo si
  SportMonks la da: **no** — el plan Starter solo tiene las temporadas de sus 5 ligas (Aguirre:
  4 temporadas de Liga MX desde 2024; Abel/Silvera: 0; Martirena: no existe; Franco Romero:
  devuelve un homónimo nacido en 2000). Gerardo agregó las filas a la hoja "Hitos" del Excel
  (carrera filas 26-30, selección filas 42-46) y se cargaron con `seed-base-hitos.mjs`
  (ahora admite `corte` por jugador: estos 5 con corte 2026-09-24, los 6 de Match Day siguen en
  2026-08-29). Verificado en la base: los 11 jugadores tienen `carrera_*_base`.
- Debut en selección de Abel: el Excel/Transfermarkt dice 10/08/2010; se dejó **2010-08-11**
  (fecha real del partido — diferencia de huso horario, confirmado por Gerardo).
- **Migración `0019` confirmada como NO aplicada** (consulta de solo lectura: 103 filas ESPN + 14
  API-Football + 309 SportMonks en las 5 ligas). Además, la red de hoy no tenía IPv6 → la
  conexión directa `db.<ref>.supabase.co` (la que usa `npm run migracion`) da `ETIMEDOUT`. Se le
  indicó a Gerardo aplicarla pegando el `.sql` en el **SQL Editor** del panel de Supabase.
  **Aplicada ese mismo día y verificada:** en las 5 ligas quedan solo las 309 filas `sportmonks`
  (0 ESPN, 0 API-Football); `partidos` total 315, `proximos_partidos` 313 filas.

### 2026-09-16 — Sesión 8 (roster definitivo de Calendario General + fix de sync)

La agencia mandó por voz/chat la lista **definitiva y confirmada** de los dos servicios.
Se cruzó contra `jugadores.servicio_match_day`/`servicio_contenido` en producción y aparecieron
3 diferencias con lo cargado en Sesión 7:

- **Nahitan Nández SÍ va en Calendario General** — revierte la nota de Sesión 7 ("Nahitan NO
  va, no está en 'Nuevos'"). Se prendió `servicio_contenido=true` (ya existía por Match Day).
- **Sergio Rochet y Luis Mejía NO estaban en la lista de la agencia** — **borrados** de
  `jugadores` (no solo el flag: DELETE completo, confirmado por Gerardo). Cascade limpió sus
  filas en `partidos_jugadores`/`estadisticas_partido` (tenían, pese a ser solo-Contenido — ver
  el bug de abajo). Efecto: SC Internacional se queda sin ningún jugador `servicio_contenido`,
  así que su aniversario de fundación deja de aparecer en Calendario General (lo resuelve solo
  el `exists(...)` de `agenda_contenido`, sin tocar nada). Club Nacional no se afecta (le quedan
  Martirena y Silvera).
- Roster final verificado en prod: **Match Day 6** = Nández/Al-Qadisiyah, Pereira/Toluca,
  Sosa/RB Bragantino, Méndez/Colo-Colo, Amaro/Genk, Fernández/Atlante (sin cambios, coincide
  con Sesión 7). **Calendario General 11** = los 6 de Match Day + Aguirre, Hernández,
  Martirena, Silvera, Romero.

**Bug encontrado y corregido (separado del dato):** `sync-partidos` y `sync-fixtures-espn`
consultaban `jugadores` filtrando solo por `activo=true`, sin `servicio_match_day` — un jugador
solo-Contenido terminaba con fixtures reales en `partidos_jugadores`/`estadisticas_partido`, que
se cuelan en Match Day porque el bloque 1 (partidos) de `agenda_anual` sale de
`proximos_partidos` **sin** guardia de servicio (a diferencia de los bloques 4-6, que sí la
tienen desde la migración `0014`). Así fue como Rochet y Mejía habían quedado con 1 y 2 partidos
sincronizados pese a nunca haber sido Match Day. Fix: las dos funciones ahora filtran
`.eq('servicio_match_day', true)` en la consulta de jugadores. `sync-roster` (traspasos) es un
caso distinto: el club actual SÍ se actualiza para cualquier jugador activo (Contenido también
necesita el club al día para su aniversario de fundación) — lo que se frenó fue el **hito** de
traspaso (bloque 3 de `agenda_anual`, tampoco tiene guardia): ahora solo se crea si
`servicio_match_day`. `npm test` (94/94) y `npm run build` verificados tras el cambio.
**Pendiente: desplegar `sync-partidos`, `sync-fixtures-espn` y `sync-roster`** — el deploy a
prod quedó bloqueado por el permiso de auto-mode de Claude Code, Gerardo lo corre a mano con
`npm run deploy:funcion -- <nombre>` (ver §5).

**Pregunta de Gerardo — fuente de las fechas manuales (cumpleaños, fundación, debut,
debut_selección):** ¿Excel o API? Se recomendó Excel — es exactamente el patrón que ya usa el
proyecto (`origen='manual'`, ver `contexto.md`) y evita la clase de error de esta sesión (los 3
jugadores mal cargados vinieron de transcribir el Excel a mano en `seed-jugadores-contenido.mjs`).
Falta construir `scripts/importar-datos-manuales.ts` (ya anotado en §5 desde Sesión 3, sin
hacer): que lea el `.xlsx` directo con una librería (`xlsx`/`exceljs`) en vez de que cada
actualización pase por transcribir valores a mano en un array — Gerardo edita la hoja, sube el
archivo, corre un script, listo. Sin decidir todavía si se construye ahora o se sigue con el
patrón de seed manual mientras el volumen de cambios sea bajo.

### 2026-09-10 — Sesión 7 (Calendario General — implementado)

La agencia pidió, antes de cerrar Fase 1, un **segundo calendario**. Diseño y decisiones:

- **Dos servicios distintos.** "Match Day" = seguimiento de fixture, los 6 representados
  de siempre (es la vista `/calendario` actual, solo se le cambia el rótulo a
  **"Match Day"**). "Contenido / otros servicios" = arte y comunicación para un grupo más
  amplio (12 jugadores de la pestaña **"Nuevos"** del Excel), sin seguir sus partidos.
- **"Calendario General"** (`/calendario-general`, nav de 4 ítems) muestra fechas de
  contenido de esos 12: cumpleaños · aniversario de fundación del club · aniversario del
  debut en selección · **aniversario del debut profesional** (fuente nueva). Sin partidos.
- Los **7 jugadores genuinamente nuevos** (Aguirre, Rochet, Abel Hernández, Martirena,
  Mejía, Silvera, Romero) + sus 4 clubes (Tigres UANL, SC Internacional, Peñarol,
  Nacional) entran a `jugadores`/`clubes` (`origen='manual'`). Aparecen también en la
  vista Jugadores y en el buscador con badge "Contenido" y **ficha slim** (sin
  partidos/estadísticas/hitos). Nahitan NO va (no está en "Nuevos" — decisión de Gerardo).
- **Camino A** (aprobado): banderas `jugadores.servicio_match_day` / `servicio_contenido`,
  guardia en `agenda_anual` para que Match Day quede **idéntico**, y una vista nueva y
  chica `agenda_contenido` para el Calendario General. Migración `0014`, reversible.
- **Spec + plan:** `planeacion/specs/` y `planeacion/plans/2026-09-10-calendario-general.md`.

**Implementación** (subagent-driven, 13 commits `7999aad`…`86ac083`, en `main`):

- **Migración `0014_calendario_general.sql`** (aplicada a prod, aditiva/reversible):
  `jugadores.servicio_match_day` (default `true` → los 6 quedan solos) + `servicio_contenido`
  (default `false`). `agenda_anual` gana un guardia `and servicio_match_day` en los 3 bloques
  de fecha fija (bloque de aniversario de club vía `exists(...)`) — **salida idéntica hoy**.
  Vista nueva `agenda_contenido` = 4 proyecciones de fecha fija (cumpleaños, aniversario de
  club, de debut en selección, de **debut profesional**), roster `servicio_contenido`, mismas
  11 columnas que `agenda_anual`, `security_invoker`. `npm run tipos:db` regenerado.
- **Gate "Match Day idéntico":** diff del set de eventos de `agenda_anual`
  (`fuente in (cumpleanos, aniversario_club, aniversario_seleccion)`, 2025-2028) **vacío**
  antes/después de la migración y después del seed (los 7 nuevos son `servicio_match_day=false`).
  El `exists(...)` del bloque de aniversario de club fue clave: sin él, los 4 clubes nuevos con
  `fecha_fundacion` habrían inyectado ~16 aniversarios a Match Day.
- **Frontend:** `lib/agenda/notas-proximas.ts` (`FuenteAgenda` += `aniversario_debut`,
  `FUENTES_CONTENIDO`), `lib/jugadores/datos-contenido.ts` (`proximoAniversario` puro, 4 tests),
  `repositorio-agenda.ts` (2º arg `vista`), `repositorio-jugadores.ts` (`soloContenido` +
  `clubFechaFundacion`). Nav de 4 ítems (**Partidos · Match Day · Calendario general ·
  Jugadores**). `/calendario` solo cambia el `<h1>` a "Match Day". Página nueva
  `app/(app)/calendario-general/page.tsx`.
- **Ficha slim** para jugadores solo-contenido: `lib/jugadores/cargar-ficha-contenido.ts`,
  `components/jugadores/FichaContenido.tsx` (cabecera + "Datos para contenido" + "Fechas
  señaladas"; sin partidos/estadísticas/hitos), `components/paneles/PanelJugadorContenido.tsx`,
  `app/api/paneles/jugador-contenido/route.ts` (SSR→RLS, 404 si no es `servicio_contenido`),
  `TipoPanel` += `'jugador-contenido'`, branch en `/jugadores/[jugadorId]`. Badge "Contenido"
  en `GrillaPlantel` y `Buscador` (`.jug__servicio` / `.res__tag` nuevos en `styles/app.css`,
  geometría igual a `.jug__pais`).
- **Datos (a prod):** `scripts/seed-jugadores-contenido.mjs` (`npm run seed:jugadores-contenido`)
  — 4 clubes (Tigres UANL, SC Internacional, CA Peñarol, Club Nacional, con `fecha_fundacion`)
  + 7 jugadores (`origen='manual'`, `servicio_match_day=false`, `servicio_contenido=true`,
  fechas de la pestaña "Nuevos" normalizadas a mano) + `servicio_contenido=true` en los 5
  existentes de esa lista (nada más se les toca). `scripts/enriquecer-jugadores-contenido.mjs`
  (`npm run enriquecer:jugadores-contenido`) — posición/nacionalidad/foto de los 7 desde
  API-Football, traducidas a español (`POSICION_ES`, `PAIS_ES`). `npm run seed:escudos`
  re-corrido para los 4 clubes. Contadores post-seed: `servicio_contenido`=12,
  `servicio_match_day`=6, `agenda_contenido`=148 filas.
- **Review:** multi-agente por task + whole-branch (opus). Sin regresiones. Fix wave aplicado
  (mensaje 404 no muestra el slug, fecha en la ficha slim con día+mes, geometría del badge,
  hover del tag del buscador, acentos en comentarios SQL, "Panamá"). 94 tests, build + lint OK.
- **Hallazgos anotados** (no bloqueantes, ver §5 y §6): (a) bug preexistente de proyección
  día-del-año en `agenda_anual` → `agenda_contenido` lo hereda (`0015` pendiente, cambia 3
  fechas de Match Day, decisión de Gerardo); (b) fundaciones de Atlante/Bragantino de la
  pestaña "Nuevos" no coinciden con el seed vigente; (c) `clubes` ganó 1 duplicado (Tigres
  UANL, ESPN + API-Football) — consistente con los dups de ESPN ya documentados; (d) franja
  de densidad de `/calendario-general` en `–` (sin partidos).

### 2026-09-08 — Sesión 6 (cont.: bug de columnas del calendario)

Gerardo reportó que en el calendario los partidos parecían caer en otro día.
**No era un problema de datos** (Atlante vs Pachuca ya estaba bien en `agenda_anual`
con `dia_local_sede` = viernes) — era que **las columnas de la grilla no coincidían con la
fila de días** (Lunes…Domingo). Medido en el navegador: encabezados en 7 columnas iguales
(~167px), pero la grilla con columnas de 35px a 312px. Causa: `demo.css` usa
`grid-template-columns: repeat(7, 1fr)` y `1fr` = `minmax(auto, 1fr)`; una celda con un
nombre de club largo en un `.ev` estira su columna y roba ancho a las demás.

- **Fix (`styles/app.css`, sin tocar `demo.css`):** `.cal__dias` y `.cal__grid` →
  `repeat(7, minmax(0, 1fr))` + `.cal__grid > .celda { min-width: 0 }`. Fuerza 7 columnas
  idénticas alineadas con el encabezado; los `.ev` largos ya cortan con "…" (regla de la demo).
- **Verificado:** encabezados y primera fila de celdas con los mismos `left`
  (`58, 225, 392, 559, 727, 894, 1061`), todas las celdas a 161px. Día 11 (viernes) en la
  5ª columna con sus dos partidos; sábado 12 sin el de Atlante. 90 tests, build + lint OK.

### 2026-09-08 — Sesión 6 (cont.: feedback de revisión 2)

- **Hero: duelo en tres líneas apiladas.** `[escudo] EQUIPO 1` / `vs` / `[escudo] EQUIPO 2`
  (`.heroA__duelo` es `flex-direction:column`; `.heroA__eq` = escudo + nombre; el `vs` es su
  propia fila, chico y en minúscula). Cada escudo queda a la izquierda de su equipo.
  `.hero--a` sigue en `min-height:420px`. Verificado: 3 filas con tops crecientes, sin
  solapar el pill "Partido del día", 0 errores.
- **Fecha del hito de Nahitan.** `jugadores.debut_seleccion` era `2015-09-18`; la correcta es
  **8/9** (Gerardo). Corregido en `scripts/seed-base-hitos.mjs` (`2015-09-08`) y re-corrido
  `npm run seed:base-hitos` — solo cambió esa fila (mismos totales, mismo corte `2026-08-29`,
  sin riesgo de doble conteo). `agenda_anual` ahora proyecta el aniversario al `2026-09-08`;
  verificado: aparece como "Hoy" en Fechas señaladas y en la celda del 8 del calendario.

### 2026-09-08 — Sesión 6 (cont.: feedback de revisión)

Tres puntos de Gerardo al revisar:

- **Escudos en el hero** (pedido): `HeroPartidoDelDia` muestra ahora una fila con los dos
  escudos (`.heroA__escudos`, `crest--lg` a 44px) arriba del duelo. Hubo que subir
  `.hero--a` a `min-height:420px` — la fila de escudos sumaba alto y el contenido (abajo por
  `justify-content:flex-end`) se metía debajo del pill "Partido del día". Verificado: 0
  solapamiento, 2 escudos `<img>`, 0 errores.
- **"Sin datos" en la ronda** (bug): `sync-fixtures-espn` **no trae `ronda`** (el *core* API
  de ESPN no tiene matchday/"Fecha N" — confirmado revisando el JSON de un evento), así que
  casi todas las tarjetas mostraban "Sin datos" en la línea del trofeo. Ahora `TarjetaPartido`
  y `PanelPartido` **ocultan esa línea si no hay `ronda`** (API-Football sí la trae para su
  ventana → ahí se sigue viendo "Regular Season - 8"). El hero ya la mostraba condicional.
  **Pendiente (opcional):** resolver `event.seasonType.$ref` de ESPN para al menos poner
  "Temporada regular" / "Apertura" — es un cambio en `_shared/espn-partido.ts` +
  `sync-fixtures-espn` + redeploy + re-sync.
- **Marca `+1`:** Gerardo autorizó el permiso → **migración `0013` aplicada** + `npm run
  tipos:db` (los tipos salieron idénticos al parche manual). El path del runner es completo:
  `npm run migracion supabase/migrations/0013_dia_local_sede.sql`. **Punto I activo:**
  verificado con `browser-automation` — Atlante FC vs Pachuca pasó de "Sábado" a **"Viernes"**,
  hora Uruguay **"00:00 +1"**, hora sede "21:00"; 7 tarjetas con marca `+1`; 0 errores.

### 2026-09-08 — Sesión 6 (cont.: escudos de clubes)

Camino 1 de la charla ("hotlink al CDN del proveedor, sin Storage"). **Aplicado a la BD.**

- **`scripts/seed-escudos.mjs`** (`npm run seed:escudos`) — llena `clubes.escudo_url` sin
  ninguna API key: la URL del logo es un patrón fijo derivado del `id_externo` que ya está en
  la fila:
  - `proveedor_externo='api-football'` → `https://media.api-sports.io/football/teams/<id>.png`
  - `proveedor_externo='espn'` → `https://a.espncdn.com/i/teamlogos/soccer/500/<id>.png`
- Verifica cada URL con HEAD (fallback GET) antes de guardar; si no resuelve, la fila queda
  como estaba (el componente `Escudo` cae a las iniciales). Nunca pisa un `escudo_url` con
  NULL. Idempotente: si ya tiene la URL deseada no la re-verifica.
- **Corrida:** 84 clubes → **83 con escudo** del CDN. El que faltaba (`Al Faisaly`, ESPN no
  lo tiene) se cargó a mano: `public/escudos/al-faisaly.png` + entrada en el mapa `MANUALES`
  del script (tiene prioridad sobre el patrón del CDN, así una corrida futura no lo pisa).
  → **84/84 con escudo.** El middleware ya excluye rutas `*.png`, así que `public/escudos/`
  se sirve sin 307.
- **Verificado** con `browser-automation` (login real): en `/partidos` 197 escudos `<img>` /
  1 `span` de iniciales / 0 imágenes rotas; en el buscador 10 `<img>` / 0 iniciales; 0
  errores de consola, 0 requests fallidos.
- Nota: `clubes` tiene filas de rivales duplicadas (una por fuente API-Football / ESPN — ver
  §4 Sesión 5); las dos copias reciben escudo, y las vistas de-duplicadas eligen cuál se
  muestra. Cuando entre API-Football Pro y se haga el merge de clubes, no hay nada que
  reajustar acá.
- `clubes.escudo_url` guarda una URL absoluta a un CDN externo (no Storage). Si un día se
  pasa a Storage (camino 2), el `Escudo` no cambia — solo el valor del campo.

### 2026-09-08 — Sesión 6 (ronda de mejoras de la web: A–I)

Lista de 9 puntos de la agencia tras revisar producción (ver §5, "Ronda de mejoras — Sesión 6").
Acordado con Gerardo: poco a poco, A–E (sin BD) → F–H → I (con migración). **I quedó dormido
hasta que Gerardo autorizó el permiso** y se aplicó la migración `0013` + `npm run tipos:db`
(ver §5 y §10) — ahora activo y verificado.

**Parte 1 — A–E (sin tocar la BD):**
- **A — "Fase 1" fuera de la cabecera.** Se borró `<span class="fase">Fase 1</span>` de
  `components/layout/BarraSuperior.tsx`. El `title` de la pestaña sigue "… — Fase 1"
  (no es "la cabecera"; si molesta, una línea en `app/layout.tsx`).
- **B — ⌘K fuera del botón Buscar.** Se borró el `<kbd>⌘K</kbd>` de `Buscador.tsx`. El atajo
  sigue funcionando.
- **C — "figura negra en forma de botón" al pie de todas las páginas.** Era el
  `<div class="toast">` **vacío** del layout: `demo.css` lo deja en `display:flex` con fondo
  `var(--text)` y el `transform` no lo esconde del todo. Fix: `.toast:empty{display:none}` en
  `styles/app.css` (no toca `demo.css`; deja de aplicar cuando el toast tenga contenido).
- **D — icono del botón de tema invertido.** Muestra el **destino**: fondo claro → luna, fondo
  oscuro → sol. `demo.css` línea 85 hace lo inverso; override en `styles/app.css` (se carga
  después). El `aria-label` ya decía "Cambiar a modo oscuro/claro".
- **E — botón para cerrar el buscador.** ✕ (`Ico "cerrar"` + `.panel__x`) en la cabecera del
  modal, reemplazando el `<kbd>ESC</kbd>`. Escape y clic en el fondo siguen cerrando.

**Parte 2 — F–H (cambios de datos/lógica):**
- **F — escudos de los DOS equipos en el buscador.** El resultado de partido mostraba solo el
  escudo del club del representado; ahora club + rival (`<span class="res__escudos">` con dos
  `<Escudo>`, CSS nuevo en `app.css` a 22px). **Los escudos reales ya cargan** (ver "Sesión 6
  cont.: escudos de clubes" en §4 — `seed-escudos.mjs`, 83/84 clubes).
- **G — doble país en la tarjeta del jugador.** La píldora sobre la foto mostraba el país del
  club y `jug__pos` abajo repetía "posición · país del club". Ahora: píldora = país del club
  (dónde juega, sin fallback a nacionalidad); `jug__pos` = "posición · **nacionalidad**".
  `GrillaPlantel.tsx` (`posicionYPais` → `posicionYNacionalidad`).
- **H — partidos pasados que seguían en "próximos".** `listarProximos()` /`listarPorJugador()`
  solo filtraban `estado != 'finalizado'`; un partido cuya fecha ya pasó pero nunca se marcó
  finalizado quedaba para siempre (caso Toluca vs Puebla 4-sep, cancelado). Se agregó
  `.or('dia_uy.gte.<hoy_uy>,dia_uy.is.null')` — saca los pasados, deja los sin fecha (finales
  a confirmar). `hoyEnUruguay()` nuevo en `lib/fechas/zonas.ts`. Verificado: `/api/buscador`
  devuelve 99 partidos, 0 con fecha pasada.

**Parte 3 — I (con migración `0013`):**
- **I — agrupar/rotular los partidos por el día en la SEDE, no en Uruguay.** Caso: Atlante vs
  Pachuca vie 21:00 México = sáb 00:00 UY, y en el calendario caía en sábado.
- **Marca "+1" estilo vuelos** (pedido de Gerardo en la misma sesión): cuando el partido, ya
  ubicado en el día de su sede, en Uruguay cae en otro día, la hora de Uruguay lleva un
  `+1` / `-1` (superíndice, `.hora__d` en `app.css`). `marcadorCambioDeDia(diaSede, diaUy)` en
  `lib/fechas/zonas.ts` (puro, 5 tests) → `"+1"` / `"-1"` / `""`. En `TarjetaPartido`,
  `HeroPartidoDelDia`, `PanelPartido` (+ aviso "en la sede se juega un día antes…") y el
  buscador ("00:00 +1 UY"). Como todo I, sólo se ve con la migración aplicada (antes
  `diaLocalSede === diaUy` → marca vacía).
- **Migración `0013_dia_local_sede.sql`** (escrita, **NO aplicada** — classifier): `create or
  replace` de `proximos_partidos` y `agenda_anual` agregando una columna `dia_local_sede` =
  `coalesce((inicio_utc at time zone zona_horaria_evento)::date, dia_uy)`. Aditiva y
  reversible (misma mecánica que 0004/0011). En `agenda_anual` los eventos sin sede
  (cumpleaños, aniversarios) repiten su `dia_uy`.
- **Frontend cableado con fallback `?? dia_uy`** para que, sin la migración, todo siga igual
  que hoy (verificado: `/partidos`, `/calendario`, `/jugadores` sin cambios ni errores):
  - `PartidoProximo.diaLocalSede` + `EventoCalendario.diaLocalSede` nuevos; repos mapean
    `fila.dia_local_sede ?? fila.dia_uy` (agenda pasa a `select('*')` para no romper si falta
    la columna).
  - `lib/partidos/utilidades.ts`: `esHoyUy`→`esHoy`, `diaDePartido(p)` nuevo; `agruparPorDia`
    y los filtros hoy/semana usan el día de la sede.
  - `lib/calendario/eventos.ts`: `agruparPorDia` + `partidosPorMes` por `diaLocalSede` (+ 2
    tests nuevos). `detalle-partido.ts` (+ 1 test), `ListaPartidos`, `HeroPartidoDelDia`,
    `TarjetasKpi`, `SeccionHitos`, `FichaJugador`, `PanelPartido`, `Buscador` → día de la sede.
  - `lib/supabase/tipos-db.ts`: **parche manual** de las 2 vistas (agrega `dia_local_sede`),
    a reemplazar por `npm run tipos:db` después de aplicar la migración.
- **Para activar I:** `npm run migracion 0013_dia_local_sede.sql` → `npm run tipos:db` → probar.

- **Verificado (todo A–I)** con `browser-automation` (login real maxi): A–E OK (cabecera sin
  "Fase 1", botón sin `kbd`, `.toast` oculto, luna/sol por tema, botón cerrar); F = 2 escudos
  por resultado; G = píldora "México/Brasil/…" + `jug__pos` "· Uruguay"; H = 0 partidos
  pasados. Pre-migración: `/partidos`, `/calendario`, `/jugadores` sin errores de consola,
  KPIs y densidad idénticos. **85 tests** (+3), build + lint OK.

### 2026-09-07 — Sesión 5 (`sync-fixtures-espn` — ventana de fixtures completa)

Implementado el diseño aprobado en Sesión 4. **El plan free de API-Football solo deja ver ~3
días** (`fixtures?date=`); ESPN, gratis, da la temporada entera. Es un PUENTE hasta que entre
API-Football Pro — todo lo que agrega es aditivo y reversible.

- **`_shared/espn-partido.ts` (+ `.test.ts`, 13 tests `node --test`) — lógica pura, testeada:**
  `normalizarEvento(evento, nuestroEspnTeamId)` (identifica NUESTRO club por su id de ESPN en
  `competitors[]`, nunca por nombre; rival + sede + `$ref` de estado), `nombreRivalDesdeName`
  (corta el `name` "{visitante} at {local}" por el ÚLTIMO " at "), `mapearEstadoEspn`
  (`type.state` pre/in/post → enum `estado_partido`; nunca inventa).
- **`_shared/espn-api.ts` — cliente fetch fino (sin tests, como `api-football.ts`):**
  `obtenerTemporadaVigente` (`/leagues/<slug>` → `season.year`; ESPN resuelve solo año
  calendario vs temporada partida), `listarEventosDeTemporada` (con filtro `dates=` nativo),
  `obtenerEvento`, `obtenerEstadoEvento`. Pace 150 ms. `getJson` trata `{error}` en un 200 y
  cuerpo no-parseable como fallo ruidoso.
- **`sync-fixtures-espn/index.ts` — Edge Function:** por cada club de la cartera mapeado a
  ESPN (`CLUBES_ESPN`, 6 hardcodeados: af-id → `{espnTeamId, ligaSlug, ligaExternoAF}`),
  temporada vigente → eventos en `[hoy−3d, hoy+300d]` → detalle de los nuevos o en `[−7d,+14d]`
  → upsert en `partidos` (`proveedor_externo='espn'`) + puente `partidos_jugadores`. Zona =
  `zonaDePais(sedePais) ?? zona del club de cartera` (liga doméstica: misma país). Estado =
  `programado` si no empezó (sin gastar llamada), si no resuelve el `$ref`. `try/catch` por
  evento (uno raro no tira la corrida; bitácora `parcial`). Deploy `--no-verify-jwt`, header
  `x-sync-secret` (mismo secreto que las otras funciones).
- **`asegurarClubEspn`:** 1) si el id de ESPN es uno de los 6 de cartera → su uuid real (no
  duplica); 2) si ya existe como club ESPN → ese; 3) si no → lo crea. `guardarPartido` busca
  por clave natural `(proveedor_externo='espn', id_externo)` ANTES de decidir insert/update —
  necesario para el derby (Toluca vs Atlante: el evento entra por la lista de los dos clubes,
  el mapa precargado no lo tendría en la 2ª pasada).
- **Migración 0011:** `create or replace` de `proximos_partidos` con `distinct on (jugador,
  con_selección, día_uy)` — un mismo partido llega por API-Football (con `fixture_id`) y por
  ESPN, no se puede cruzar por club (ids de rival distintos entre fuentes), así que se colapsa
  por jugador+día y gana API-Football. `agenda_anual` (bloque de partidos) pasa a leer de
  `proximos_partidos` (ya de-duplicada) en vez de `partidos` en crudo — 5 joins menos.
- **Migración 0012:** cron diario 03:30 UTC (entre `sync-partidos` 03:00 y `sync-roster` lun
  04:00). `timeout_milliseconds := 300000` (la 1ª corrida hace ~200 llamadas de detalle).
- **Verificado en producción:** 1ª corrida manual → `ok` / 103 partidos / 0 errores / 132 s.
  `proximos_partidos` sin duplicados (0 filas jugador+día repetidas). `/partidos` en prod
  (login real, Maxi): "100 partidos", ventana de **sep-2026 a may-2027** (antes ~3 días), las
  dos horas, sede + ciudad, 0 errores de consola. `agenda_anual` sin inflarse. 82 tests, build
  + lint OK. Cron `sync-fixtures-espn-diario` activo.
- **Consecuencia conocida (no visible en UI):** quedan filas de clubes rivales duplicadas en
  `clubes` (una por fuente — 71 de ESPN). Se limpia con un script cuando entre el plan pago.

### 2026-09-06 — Sesión 4 (cont.: spike ESPN + investigación de fuentes de datos)

Charla con Gerardo (no se codeó nada): tres preguntas de la agencia / de él.

- **API gratis con ventana de fixtures más grande.** API-Football free solo deja ver ~3 días
  (`fixtures?date=`). Opciones evaluadas:
  - **ESPN (no oficial)** — **spike hecho, FUNCIONA** para las 5 ligas de la cartera. El
    endpoint bueno es el *core* API: `sports.core.api.espn.com/v2/sports/soccer/leagues/<slug>/
    seasons/<año>/teams/<teamId>/events?limit=100` → lista de IDs de toda la temporada; luego
    `.../leagues/<slug>/events/<eventId>` por cada uno → fecha, `name` ("Away at Home"),
    `venue` con **nombre + ciudad + país inline** (→ zona con `_shared/zona-pais.ts`),
    `competitors[].homeAway` + `team.$ref` (id ESPN). El endpoint `site.api.espn.com/.../schedule`
    NO sirve: solo devuelve partidos pasados recientes.
    IDs de equipo ESPN: Genk `938` (bel.1), Toluca `223` (mex.1), Atlante `226` (mex.1),
    RB Bragantino `6079` (bra.1), Colo-Colo `2688` (chi.1), Al-Qadsiah `22022` (ksa.1).
  - **TheSportsDB** `eventsseason.php` / `eventsnextleague.php` — temporada completa, cobertura
    ok, gratis (o Patreon ~US$3). Horarios a veces imprecisos.
  - **football-data.org** — descartado: solo top-5 de Europa, no cubre Liga MX / Brasil /
    Bélgica / Arabia.
  - **API-Football Pro (~US$19/mes)** — borra el problema de raíz (sin límite de ventana,
    `next`/`last` por equipo). Entra en el tope de 20-30 acordado. Es la opción limpia si se
    paga.
- **De dónde saca Google los datos.** Licencia **Opta/Stats Perform** y **Sportradar** —
  feeds enterprise, miles a decenas de miles de USD/año, no accesibles. Lo que sí baja:
  **FBref** (Sports Reference, *potenciado por Opta*, stats por partido/temporada, cubre Liga MX
  / Brasil / Bélgica / Arabia / Chile, sin API pero tablas HTML + CSV) — **mejor fuente gratis
  para las estadísticas de jugador que faltan**; **Transfermarkt** (totales de carrera,
  traspasos); **Sofascore** (API JSON no oficial, rica, frágil por Cloudflare, ToS gris).
- **Sitios oficiales de los clubes.** Descartado: un scraper por club, frágil, se rehace en
  cada traspaso, no escala. FBref/Transfermarkt cubren los 6 con una sola integración.

### 2026-09-06 — Sesión 4 (cont.: feedback de la agencia — hero + hora local)

- **Hero "Variante A"** (`HeroPartidoDelDia` + `styles/app.css`): la demo apilaba todo
  abajo-izquierda; ahora es una grilla dentro de `.hero__b` — IZQUIERDA identidad
  (competición, duelo, jugador), DERECHA logística (etiqueta del día + **las dos horas** en
  grande + sede). Degradé cargado a la izquierda para que el texto derecho se lea. En ≤720px
  vuelve a una sola columna. No se tocó ninguna clase de `demo.css` (solo `.hero--a` +
  `.heroA__*` nuevas).
- **Hora local de la sede SIEMPRE** (la agencia la necesita para los pósters). Antes solo
  aparecía en partidos de local (nuestros 6 clubes tienen zona; un rival de la API, no):
  - `_shared/zona-pais.ts` (`zonaDePais`, puro, **7 tests**): país → zona IANA representativa.
  - `sync-partidos` → `deducirZonaSede`: cadena de respaldo **1)** zona del club local
    **2)** país de la competencia **3)** `GET /venues?id=` (copas continentales + rellena
    estadio/ciudad si faltan). Nunca inventa: si nada resuelve, queda NULL.
  - `sync-partidos` ya **no pisa con NULL** un `estadio` / `ciudad` / `zona_horaria_evento`
    que ya teníamos (de un sync mejor o de carga manual) — `estado`/marcador/ronda sí siguen
    actualizándose.
  - Migración `0010`: backfill de los partidos ya sincronizados con la zona del país de su
    competencia (cubre todas las ligas domésticas).
  - Display: `TarjetaPartido` y `PanelPartido` muestran la hora local siempre que se conozca
    la zona; cuando coincide con la de Uruguay (Brasil/Chile, UTC−3 sin DST) se aclara
    "misma hora que Uruguay" para que no parezca un bug.
- **Sin vista de resultados** (Gerardo: no hace falta ahora) — un partido finalizado sigue
  desapareciendo de la lista ("próximos").
- **Caso Toluca vs Monterrey (Leagues Cup, final)**: API-Football devuelve `venue: {id:0,
  name:null, city:null}` — no tiene la sede asignada todavía. El hero muestra "Sede a
  confirmar", el panel "Sin datos". Cuando la API la asigne, el sync diario la toma sola (y si
  Gerardo la carga a mano, ya no se pisa).
- **Verificado con `browser-automation`** (login real): hero en 2 columnas con las dos horas;
  las 5 tarjetas muestran hora local ("19:00 hora local", "misma hora que Uruguay" para
  Colo-Colo, etc.); panel de partido con las dos horas + aviso de diferencia. Sync real
  corrido (deploy de `sync-partidos`): los 7 partidos quedan con `zona_horaria_evento`.
  **69 tests**, build + lint OK, 0 errores de consola.

### 2026-09-06 — Sesión 4 (cont.: DEPLOY a Vercel + QA de producción)

- **`https://first-football-web.vercel.app`** — Fase 1 en producción. Vercel importa el repo,
  build Next 14 estándar, root `./`.
- **Env vars en Vercel (SOLO 3)**: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`,
  `NEXT_PUBLIC_DOMINIO_LOGIN=footballfirst.uy`. El `service_role` / DB pass / API key NO van
  (la app solo habla con Supabase con anon key + cookie). Documentado en `README.md` +
  `.env.local.example` (separadas de las de servidor).
- **2 bugs de producción encontrados y arreglados en el QA:**
  1. Faltaba `NEXT_PUBLIC_DOMINIO_LOGIN` → el login armaba `usuario@undefined` → "credenciales
     inválidas". Fix: `FormularioLogin` usa fallback `'footballfirst.uy'` si la env var no está
     (dominio interno fijo; la variable queda para override).
  2. El `matcher` del `middleware` no excluía archivos con extensión → en Vercel corría sobre
     `/jugadores/*.webp` y `/heroes/*.webp` y los redirigía a `/login` (307) → las fotos no
     cargaban. Fix: se agregó `.*\.(?:webp|png|jpg|...)$` a la exclusión del matcher.
- **`Deployment Protection` de Vercel** (login de Vercel sobre el sitio) → apagado: la app ya
  tiene su propio login. `Settings → Deployment Protection → Vercel Authentication → Off`.
- **NO hizo falta tocar Supabase Auth URL Configuration**: el login es `signInWithPassword`,
  no usa redirect URLs. Si más adelante entra recuperación de contraseña / magic links / OAuth,
  ahí sí hay que agregar el dominio de Vercel al Site URL.
- **QA de producción (browser-automation, login real como `alexis`)**: login 1.9s (warm);
  `partidos` con hero + 4 tarjetas + KPIs; panel de jugador (5 bloques) y de partido; buscador
  ⌘K ("colo" → Javier Méndez + Colo-Colo vs Huachipato); tema light→dark persiste tras recarga;
  panel "Mi cuenta" con las 3 pestañas; calendario 42 celdas + 6 `.ev` de partido; las 6 fotos
  de jugadores cargan (200 `image/webp`, `naturalWidth` 600); **mobile 390px sin scroll
  horizontal** en las 3 vistas, panel a pantalla completa. **0 errores de consola.**
- **Limitación conocida (no bug)**: Vercel serverless — el primer hit tras un rato de inactividad
  tarda 20-35s (cold start); en warm todo es ~1-2s. Para ~4 usuarios internos es tolerable en
  Fase 1. Si molesta: Vercel Pro con "Fluid Compute" / cron de keep-warm, o pasar rutas a
  `edge` runtime donde se pueda.

### 2026-09-06 — Sesión 4 (cont.: panel de perfil "Mi cuenta")

- **Migración `0009`**: `perfiles.avisos jsonb` (default `{hitos,partidos,resumen}: true`). El
  envío de notificaciones es Fase 2; esto solo persiste la preferencia.
- **`sesionActual()`** ahora también trae `avisos` (misma consulta) con un normalizador a
  booleanos. `/api/paneles/perfil` lo reusa (+ `usuarioId` para los `.update`).
- **`use-panel.ts`**: `TipoPanel` += `'perfil'`. Para perfil `id` es opcional (si viene, es la
  pestaña inicial: `?panel=perfil&id=clave`). Nuevo helper puro `rutaPanel(pathname, tipo, id?)`
  para los disparadores que no viven en una vista (buscador, menú de usuario) — arman la URL
  sin `useSearchParams`, sin depender de `<Suspense>`. `Buscador` pasa a usarlo.
- **`components/paneles/PanelPerfil.tsx`** — 3 pestañas (`.barra`/`.chip`):
  - **Datos**: nombre editable → `perfiles.update({ nombre_completo })` + `router.refresh()`
    (la barra superior lo relee). Correo y rol solo lectura, con el `.aviso` de la demo.
  - **Contraseña**: nueva + repetir → `validarContrasena` (`lib/perfil/`, puro, 5 tests) →
    `auth.updateUser({ password })`. **Sin campo "actual"**: Supabase no lo verifica con la
    sesión activa, dejarlo implicaría un chequeo que no ocurre.
  - **Notificaciones**: 3 switches (`.switch`) → `perfiles.update({ avisos })` optimista (si
    falla, revierte). Nota de que el envío llega en Fase 2.
  - Sin bloque de foto (Fase 2, Storage).
- **`PanelLateral`**: maneja `tipo === 'perfil'` (título "Mi cuenta", fetch a
  `/api/paneles/perfil`, abre sin `id`). **`BarraSuperior`**: los 3 items del menú de usuario
  (Mi perfil / Cambiar contraseña / Notificaciones) dejan de estar `disabled` → abren el panel
  en la pestaña correspondiente y cierran el menú.
- **Verificado con `browser-automation`** (login real): abre "Mi cuenta" desde el menú en la
  pestaña Datos; cambiar el nombre lo refleja en la barra superior; validaciones de contraseña
  ("8 caracteres", "no coinciden"); togglear un aviso persiste (confirmado contra el endpoint)
  y se revierte; "Cambiar contraseña" del menú abre directo en esa pestaña. **62 tests**,
  build + lint OK, 0 errores de consola.

### 2026-09-06 — Sesión 4 (cont.: toggle de tema claro/oscuro)

- **Migración `0008`**: `perfiles.tema text not null default 'claro' check (tema in ('claro','oscuro'))`.
  La RLS `perfiles_update_propio` (0001) ya deja que el usuario actualice su fila mientras no
  cambie `rol` → el toggle escribe directo desde el cliente, sin endpoint.
- **`lib/sesion/sesion-actual.ts`** (`sesionActual`, `React.cache`): trae `{ usuarioId, email,
  nombreCompleto, cargo, tema }` en una consulta. Lo llaman el **layout raíz** (para pintar
  `<html data-theme>` server-side, cero parpadeo) y `app/(app)/layout.tsx` (que antes hacía
  `getUser()` + un `select` aparte — unificados; `cache` evita la 2ª ida a la BD por request).
  Efecto colateral esperado: el layout raíz ahora lee cookies → `/`, `/login` y `/_not-found`
  pasan de estáticas a dinámicas (`ƒ`). Para una app interna sin SEO no importa.
- **`components/layout/ToggleTema.tsx`**: reemplaza el `<button id="tema" disabled>` de
  andamiaje. Al alternar: cambia `document.documentElement.dataset.theme` al instante
  (`light`/`dark` explícito — el CSS de la demo alterna el ícono sol/luna por ese valor) y
  después `perfiles.update({ tema }).eq('id', usuarioId)` con el cliente del navegador. Si la
  escritura falla, el cambio visual ya se aplicó y queda en consola.
- **Verificado con `browser-automation`**: togglear cambia `data-theme`, el ícono y el fondo
  (`#0e0c0b` en oscuro); recargar **mantiene** el tema (leído del perfil, sin flash); un 2º
  usuario (`maxi`) tiene su propia preferencia sin verse afectado. `npm test` 57, build + lint
  OK, 0 errores de consola.

### 2026-09-06 — Sesión 4 (cont.: buscador global ⌘K)

- **`lib/buscador/indexar.ts`** (`buscar`, puro, **8 tests**): filtra plantel + próximos
  partidos sin distinción de acentos ni mayúsculas (`normalizar` = NFD + strip de marcas
  combinantes, igual que `norm()` de la demo). Indexa: jugador por nombre/apodo/club/posición/
  país/nacionalidad; partido por club/rival/competencia (nombre y código)/estadio/ciudad.
  Consulta vacía → primeros 5 próximos partidos (`vacia: true`). Partidos deduplicados por
  `partidoId` (la vista trae una fila por representado), tope 8.
- **`app/api/buscador/route.ts`** — precarga: `listar()` + `listarProximos()` (cliente SSR →
  RLS). Se llama una sola vez, la primera vez que se abre el modal.
- **`components/buscador/Buscador.tsx`** (Client, va en `BarraSuperior`): renderiza el botón
  `.buscabtn` **y** el modal `.busca`. Abre con ⌘/Ctrl+K (listener global) o clic; foco al
  input; Escape y clic en el fondo cierran; Tab atrapado dentro del modal; al cerrar el foco
  vuelve al botón. Un resultado (`.res`) cierra el modal y abre el panel lateral
  (`router.push(?panel=…&id=…)` — se arma la URL directo, sin `useSearchParams`, así el
  componente del `<header>` no necesita `<Suspense>`).
- `BarraSuperior`: el `<button className="buscabtn" disabled>` de andamiaje se reemplazó por
  `<Buscador />`.
- **Verificado con `browser-automation`** (login real): abre con Ctrl+K y con clic, input
  focado; consulta vacía muestra "Próximos partidos"; "nandez" → Nández **y** Fernández
  (substring, igual que la demo); "zxqw" → "Nada coincide"; clic en resultado de jugador y de
  partido abre el panel correspondiente y cierra el modal; Escape cierra y **el foco vuelve al
  botón**. **57 tests**, build + lint OK, 0 errores de consola.

### 2026-09-06 — Sesión 4 (cont.: panel lateral — partido + jugador)

- **Estado del panel en la URL** (`lib/paneles/use-panel.ts` → hook `usePanel`; nombre en
  inglés a propósito: `react-hooks/rules-of-hooks` solo reconoce un hook si empieza con
  `use`). `abrir(tipo, id)` agrega `?panel=…&id=…` al path actual (`router.push`,
  `scroll:false`); `cerrar()` los saca. Así se abre desde cualquier vista, "atrás"/Escape/velo
  lo cierran, y las rutas propias quedan intactas.
- **`components/paneles/PanelLateral.tsx`** (una instancia, en `app/(app)/layout.tsx` bajo
  `<Suspense>` — usa `useSearchParams`). Traduce el estado de la URL a `.panel.on`/`.velo.on`,
  trae los datos del endpoint, y maneja la accesibilidad del diálogo igual que
  `mostrarPanel`/`cerrarPanel` de la demo: guarda el foco previo → foco al botón Cerrar;
  Escape / clic en velo / X cierran; **Tab atrapado** dentro del panel; al cerrar el foco
  **vuelve** al disparador. Durante la animación de salida deja el contenido anterior visible
  (el panel queda `aria-hidden`).
- **`app/api/paneles/{jugador,partido}/route.ts`** — endpoints JSON con el cliente SSR
  (cookies → RLS). El de jugador reusa `lib/jugadores/cargar-ficha.ts` (`cargarFichaJugador`,
  extraído también de la página `/jugadores/[id]` para no duplicar). El de partido usa
  `lib/paneles/cargar-detalle-partido.ts`. 404 si no existe.
- **`lib/paneles/detalle-partido.ts`** (`plegarDetallePartido`, puro, **8 tests**): pliega las
  1-2 filas de `proximos_partidos` de un partido en una forma con `jugadores[]`. Resuelve el
  caso **derby** (Toluca vs Atlante = dos representados en equipos rivales): el duelo pasa a
  ser entre sus dos clubes y `representadoEsLocal` queda `null` (no hay "un" lado nuestro).
- **`RepositorioPartidosSupabase.listarPorPartido(id)`** — nuevo, filtra la vista por
  `partido_id` sin filtro de estado (se pidió ese partido puntual).
- **`components/paneles/{PanelJugador,PanelPartido}.tsx`** — `PanelJugador` reusa
  `FichaJugador` tal cual. `PanelPartido` es el marcado de `abrirPanelPartido()` de la demo
  (competición, duelo con escudos, ronda, horario UY + sede + aviso de diferencia, sede,
  hitos en el partido, "jugador a cubrir" que **salta** al panel de ese jugador).
- **Vistas cableadas para abrir el panel**: `GrillaPlantel` (`.jug` → `panel=jugador`, ya no
  navega a la ruta), `TarjetaPartido` (prop `onAbrir` → `role="button"` + Enter/Espacio),
  `HeroPartidoDelDia` (pasa a `'use client'`), `Calendario` (los `.ev` de **partido** pasan a
  `<button>`; cumpleaños/aniversarios siguen `<div>` como en la demo).
- **Verificado con `browser-automation`** (login real): panel jugador desde la grilla (foco al
  botón Cerrar), Escape cierra y **el foco vuelve a la tarjeta**; panel partido desde el hero
  ("Toluca vs Monterrey", horario con aviso de diferencia); "jugador a cubrir" salta al panel
  del jugador; clic en el velo cierra; `.ev` de partido del calendario abre el panel;
  `/jugadores/[id]` directo sigue renderizando sin panel. **49 tests**, build + lint OK, 0
  errores de consola.

### 2026-09-06 — Sesión 4 (vista `jugadores` + ficha)

- **Fotos de los 6 representados**: Gerardo pasó 6 originales (nombres/formatos/tamaños
  dispares, algunas < 800 px — sigue buscando mejores). Procesadas con ffmpeg a
  `public/jugadores/<slug>.webp` 600×800 (3:4, "cover" centrado, calidad 80, ~15–40 KB);
  `fernandez` era plano entero → recorte propio a cabeza+torso. `.gitignore` versiona **solo**
  esos 6 `.webp` + el LEEME (los originales quedan afuera, igual criterio que `public/heroes/`).
  `scripts/seed-fotos-jugadores.mjs` (`npm run seed:fotos`) guarda `/jugadores/<slug>.webp` en
  `jugadores.foto_url` (match por `id_externo`, idempotente).
- **Migración `0007_temporada_actual.sql`** — vista `temporada_actual`: agrega
  `estadisticas_partido` del **año calendario en curso en hora de Uruguay**
  (`date_part('year', inicio_utc at time zone 'America/Montevideo')`), solo partidos de club
  (`partidos_jugadores.con_seleccion = false`, igual que `totales_jugador`). `minutos` /
  `valoracion_promedio` NULL-ables. Un jugador sin partidos este año **no aparece** → la ficha
  lo trata como "la temporada recién arranca", no como ceros. **Aproximada**: es año
  calendario, no respeta el corte real de cada liga (Bélgica/Arabia ~agosto) — pendiente §5.
  Hoy solo Martín Fernández tiene fila (1 partido, 44′, rating 6.26).
- **`lib/jugadores/datos-contenido.ts`** (puro, 8 tests `node --test`): `datosParaContenido(fechas, hoyUy)`
  → `edad`, `aniosEnClub` (1 decimal), `aniosDeCarrera` (entero), `cumpleLegible` ("28 de
  diciembre"). Fechas civiles ancladas a UTC (mismo patrón que `notas-proximas.ts`). Cualquier
  fecha ausente / inválida / **en el futuro** → `null`, nunca 0 ni NaN.
- **`lib/repositorios/tipos.ts`**: + `JugadorPlantel`, `TemporadaActual`, `JugadorFicha`,
  interfaz `RepositorioJugadores` (`listar` / `obtener` / `temporadaActual`).
- **`lib/repositorios/repositorio-jugadores.ts`** — `RepositorioJugadoresSupabase`. Embebe el
  club con `clubes!jugadores_club_actual_id_fkey(...)` (hay que **desambiguar por nombre de la
  FK**: `jugadores.club_actual_id` tiene relaciones a `clubes` y al view `proximos_partidos`,
  un `clubes(...)` a secas da "Could not find a relationship"). Carrera de `totales_jugador`
  (merge en JS, no se puede embeber un view). `obtener()` valida que el id sea UUID **antes**
  de consultar → un id con otra forma es 404, no un 500 por `invalid input syntax for type uuid`.
- **`components/jugadores/GrillaPlantel.tsx`** (Client): `.plantel` + `.jug` (1:1 con
  `renderPlantel()` de la demo). `<button>` que navega a la ficha (`router.push`, mismo criterio
  que `Nav`). Foto en `<img class="jug__foto">` con fallback a `.jug__fb` si falla. Divergencia:
  `.jug__pos` muestra **"posición · país del club"** (la demo mostraba "posición · liga"; no hay
  "liga principal" por jugador en el modelo).
- **`components/jugadores/FichaJugador.tsx`** (render puro): bloques `.bloque`/`.datos`/`.filaht`/
  `.lst` de la demo. Divergencias, todas por dato faltante (cero invenciones): "Carrera" sin
  minutos ni min/partido (`*_base` solo guarda pj/g/a); celda numérica sin dato → **"—"** (el
  "Sin datos" chillón se reserva para bloques enteros vacíos `.sinDato`); bloque de temporada
  rotulado **"Este año (AAAA)"**. Cumpleaños en **dos lugares** (pedido de Gerardo): línea de
  identidad (`… · N años`) y bloque "Datos para contenido" (`Cumpleaños: 28 de febrero`).
  Próximos partidos **no clicables** todavía (paneles, sesión aparte).
- **`app/(app)/jugadores/page.tsx`** + **`[jugadorId]/page.tsx`**: Server Components. La grilla
  calcula la frase del hito más próximo por jugador con el mismo motor que `partidos`. La ficha
  hace `notFound()` si el id no existe. `[jugadorId]` = UUID de `jugadores.id`.
- **Verificado con `browser-automation`** (login real como `alexis`): grilla con 6 tarjetas,
  las 6 fotos cargan, pills de país, stats de carrera al hover; ficha de Fede (temporada vacía
  → "recién arranca") y de Martín (temporada con datos reales); id inexistente → 404. `npm test`
  40/40, `npm run build` OK. **0 errores de consola.**
- **Datos manuales de la ficha cargados** (Gerardo los sumó a la hoja 1 del Excel): `debut`
  profesional, `fichaje` al club actual e `instagram` (`@handle`) de los 6.
  `seed-datos-manuales.mjs` ampliado a todos los campos manuales de la hoja 1 (antes solo
  nacimiento + fundación) y corrido. La ficha de Fede pasó a mostrar "2.7 Años en el club",
  "7 Años de carrera" y `@fede_pereira6` con datos reales.
- **"Meses en el club" para fichajes recientes**: 4 de los 6 se ficharon en 2026 (< 1 año).
  `datosParaContenido` devuelve además `mesesEnClub`; la ficha muestra "1 Mes en el club" /
  "2 Meses en el club" (singular/plural) cuando `aniosEnClub < 1`, y "2.7 Años en el club"
  cuando es más — "0 años" se leía como dato faltante. 41 tests.

### 2026-09-05 — Sesión 3 (cont.: vista `calendario` conectada a `agenda_anual`)

- Gerardo reportó: el aniversario del debut de Kevin Amaro salía como nota pero NO marcado
  en la grilla; faltaba la franja anual de meses y los partidos de la semana. Todo resuelto.
- **`lib/calendario/eventos.ts`** (puro, 4 tests): `EventoCalendario` + `agruparPorDia`
  (deduplica partidos por `refId` — la vista trae una fila por representado), `partidosPorMes`
  (franja de densidad), `celdasDelMes` (42 celdas, semana lunes→domingo, igual que
  `renderCal()` de la demo). Ojo: cumpleaños/aniversarios traen `cuando_utc` sintético
  (mediodía), así que el orden "partidos primero" se decide por `fuente === 'partido'`.
- **`repositorio-agenda.ts`** + `listarEventos(desde, hasta)` — trae todo lo fechado de
  `agenda_anual` en un rango.
- **`components/calendario/Calendario.tsx`** (Client): franja `.anio` + nav de mes + grilla
  `.cal__grid` + leyenda, clases 1:1 con la demo. El server trae TODOS los eventos de la
  ventana de proyección ([-1, +2] años) una sola vez; navegar meses/años no vuelve a pedir
  nada. Los `.ev` son `<div>` (no clicables hasta la sesión de paneles).
- `calendario/page.tsx`: reemplazado el esqueleto por `<Calendario>`. "Fechas señaladas"
  sigue arriba.
- **Verificado con browser-automation**: franja con Sep=5 marcado, grilla de Septiembre 2026
  con los 5 partidos de la semana (Sep 4/5/6), Sep 5 = `celda--hoy`, **Sep 9 marca el
  aniversario de Kevin Amaro** y Sep 18 el de Nahitan, cumpleaños de Nacho el 31/8. Nav
  "mes siguiente" → Octubre 2026. 0 errores de consola.

### 2026-09-05 — Sesión 3 (cont.: fotos del hero cableadas)

- Gerardo pasó 8 fotos (Unsplash). Procesadas con ffmpeg a WebP 1920×1080 (recorte 16:9
  anclado arriba, leve bajada de exposición), 2 por tipo de competencia, en `public/heroes/`
  (`{liga|copa|continental|seleccion}-{1,2}.webp`). Ver `public/heroes/LEEME.md`.
- **`lib/partidos/hero-imagen.ts`** (puro, 4 tests): `imagenHero(competenciaTipo, partidoId)`
  → `/heroes/{tipo}-{1|2}.webp`, variante estable por hash del id; `null` si el tipo es
  desconocido.
- **`HeroPartidoDelDia.tsx`**: renderiza `<img className="hero__bg">` — **clase que la demo
  YA estilizaba** (`grayscale(1) brightness(.46)` + `.hero__grad`), cero CSS nuevo. Al ir en
  grises y oscurecida, cualquier estadio identificable queda genérico y el texto blanco se
  lee. Sin tipo → queda el degradé `.hero__fb` (como antes).
- Verificado con browser-automation: el hero de "RB Bragantino vs Bahia" (Serie A → `liga`)
  carga `/heroes/liga-2.webp` (1920×1080), filtro de la demo aplicado, texto legible, 0
  errores de consola.

### 2026-09-05 — Sesión 3 (cont.: `sync-estadisticas` — stats por partido automáticas)

- **Spike**: `GET /fixtures/players?fixture=` y `GET /fixtures?id=` **funcionan en el plan
  free** (verificado con un fixture finalizado real). Con eso las stats semana a semana se
  automatizan **sin pagar** — el Excel semanal deja de hacer falta (solo un refresco raro de
  la base histórica).
- **`_shared/estadisticas.ts`** — `extraerLineaJugador(respuesta, idExterno)` puro, **7 tests**.
  Convención de NULL de API-Football en ese endpoint: si el jugador **tiene línea**, `null` en
  goles/asistencias/tarjetas = **0** (jugó y no sumó); `minutos`/`valoracion` en `null` sí son
  "sin dato". Suplente no usado (minutos 0/null) → se marca `convocado` pero **no** se crea
  fila de estadística (si no, contaría un partido no jugado en `totales_jugador`).
- **`sync-estadisticas/index.ts`** (Edge Function + cron diario 05:00 UTC, migración `0006`):
  candidatos = `partidos_jugadores.convocado IS NULL` con el partido ya empezado y dentro de
  15 días; hasta 8 por corrida. Por candidato: `/fixtures?id=` (corrige `partidos.estado` +
  marcador si `sync-partidos` ya no lo veía) y, si terminó, `/fixtures/players` → upsert en
  `estadisticas_partido` + `partidos_jugadores.convocado` (true si figuró, false si no).
  Alimenta `totales_jugador` → **el motor de hitos se actualiza solo**.
- **Alcance Fase 1**: solo suma a **carrera** (fixtures de club, `con_seleccion=false`). Las
  stats de selección siguen de la base hasta que haya un sync de partidos de selección.
- **`sync-partidos` ajustado**: el upsert de `partidos_jugadores` pasa a `ignoreDuplicates`
  para no pisar `convocado` en cada corrida diaria (lo escribe `sync-estadisticas`).
- **Verificado end-to-end** (deploy real + curl): con un fixture finalizado real (1519477) y
  Nacho Sosa prestando su `id_externo` a un jugador que jugó ahí → `estadisticas_partido`
  cargada (34', 1 gol, rating 8.2), `partido.estado` `programado`→`finalizado` con marcador
  1:1, `convocado`→true, y **`totales_jugador` de Nacho pj 152→153 / g 4→5** (base + lo
  sincronizado). 2ª corrida no duplica. Todo restaurado (id_externo, partido test borrado).

### 2026-09-05 — Sesión 3 (base de hitos + "Fechas señaladas" + cambio de club automático)

- **Excel actualizado por Gerardo** (`FirstUY/Datos de jugadores y clubes.xlsx`, fuera del
  repo por `.gitignore`): hoja "Hitos" con estadísticas de carrera / selección / temporada
  actual de los 6 (fuente **Transfermarkt**, corte **2026-08-29**, próxima 2026-09-05); hoja
  "Hoja2" con 7 APIs candidatas (Transfermarkt, footballdata.io, TheSportsDB, FBref,
  thestatsapi, ESPN unofficial, Yahoo unofficial). Evaluación en §11.
- **`scripts/seed-base-hitos.mjs`** (`npm run seed:base-hitos`): carga `jugadores.*_base`
  (carrera pj/g/a + selección pj/g) y `debut_seleccion` desde esos números. Corte en
  `base_actualizada_en = 2026-08-29`: `sync-estadisticas` (cuando exista) solo debe sumar
  partidos posteriores para no doble-contar. Verificado: `totales_jugador` propaga bien, y
  el motor da **0 hitos hoy** (confirmado replicando la fórmula de `lib/motor-hitos`).
- **`scripts/seed-datos-manuales.mjs`** (`npm run seed:datos-manuales`): carga los 6
  cumpleaños (`jugadores.fecha_nacimiento`) y las 6 fundaciones de club
  (`clubes.fecha_fundacion`) de la hoja 1 del Excel (valores fijos, ya confirmados en
  contexto.md §9). Interino hasta que exista el importador del .xlsx.
- **Migración `0004`**: `jugadores.debut_seleccion date` (distinta de `debut`, que queda
  para el debut profesional) + `agenda_anual` gana el bloque **`aniversario_seleccion`**
  (proyección anual, mismo patrón que cumpleaños/aniversario_club). `create or replace view`
  (no cambia columnas). Cargados: Nahitan 2015-09-18, Kevin Amaro 2025-09-09.
- **"Fechas señaladas"** — avisa con **10 días** de anticipación y marca `urgente` a **≤7**
  ("entre 10 y 7", pedido de Gerardo). Va en **calendario y partidos** (para que los
  diseñadores preparen el arte).
  - `lib/agenda/notas-proximas.ts` — puro y determinista (recibe eventos + hoy en UY), con
    test `node --test` (`npm test`, 8 casos). `DIAS_AVISO_AGENDA=10`, `DIAS_AVISO_URGENTE=7`.
  - `lib/repositorios/repositorio-agenda.ts` — lee `agenda_anual` filtrando a las 3 fuentes
    de fecha fija y a la ventana.
  - `components/agenda/NotasAgenda.tsx` — reusa `.sec`/`.hito`/`.hito--ya` de la demo (mismo
    look que "Se vienen los hitos"). No se renderiza si no hay ninguna.
  - Verificado con `browser-automation` (login real como `alexis`): la sección aparece en
    ambas vistas con la tarjeta de Kevin Amaro (debut selección, "Faltan 4 días", urgente),
    0 errores de consola.
- **Cambio de club automático — `sync-roster`** (Edge Function nueva + cron semanal):
  - **Spike previo** (`scripts/consultar-traspasos.mjs`): `GET /transfers?player=` y
    `GET /players/squads?player=` **funcionan en el plan free**; `GET /players/profiles` no
    trae el club en free. → API-Football alcanza, no hace falta Transfermarkt para esto.
  - **Solo `/transfers`** (no `/players/squads`): en ventana de partidos de estrellas,
    `/players/squads` devolvió "Liga MX All-Stars" como club de Fede Pereira — falso
    positivo real, detectado al probar. Un all-star no genera un "transfer".
  - `_shared/roster.ts` (puro, 9 tests): auto-aplica solo si el traspaso más reciente es
    **reciente** (≤200 días) y el destino **no parece representativo** (`/all-stars?|selecci|
    xi/i`). Lo demás → `revisar` (se registra en `sincronizaciones.parametros.sospechas`,
    **no toca el dato**). Nunca deja `club_actual_id` en NULL.
  - `sync-roster/index.ts`: por cada jugador activo, `/transfers` → si aplica: upsert del
    club nuevo + `update jugadores.club_actual_id` + upsert `hito` tipo `traspaso`
    (`origen='derivado'`, idempotente por la clave natural). `proximos_partidos` resuelve el
    club desde el jugador, así que los fixtures lo siguen solos.
  - Migración `0005`: `recurso_sync` += `'roster'` (para la bitácora) + `cron.schedule`
    `sync-roster-semanal` lunes 04:00 UTC (después del sync diario), `timeout 120000`.
  - `scripts/desplegar-funcion.mjs` (`npm run deploy:funcion -- <nombre>`) — wrapper del CLI
    de Supabase para deployar con `--no-verify-jwt` sin Docker.
  - **Verificado de punta a punta** (deploy real + curl con `x-sync-secret`): baseline = 0
    cambios / 0 falsos positivos; desviar a Kevin Amaro a Toluca → corrige a Genk + crea
    "Fichaje a Genk (desde Liverpool Montevideo)" fechado 2026-08-17; 2ª corrida no duplica
    el hito. Datos restaurados (los 6 en su club, 0 hitos).
  - **Sospechas conocidas** (no es bug, ver §6): API-Football no tiene el traspaso reciente
    de Nacho / Javi / Martín a Bragantino/Colo-Colo/Atlante — su último `/transfers` apunta
    a un club uruguayo viejo. `sync-roster` los flaggea `revisar` cada semana sin tocar nada.

### 2026-09-05 — Sesión 2 (cont.: motor de hitos — esqueleto completo, esperando números base)
- Gerardo decidió: **espera su lista de ~20 APIs candidatas** (algunas no cubren las ligas de
  la cartera, pero puede haber alguna útil, ESPN como candidato natural) antes de considerar
  subir de plan en API-Football por la ventana corta de fechas (ver entrada anterior). No se
  toca nada de la sync hasta entonces.
- **Migración `0003_motor_hitos.sql`**: 5 columnas nuevas en `jugadores`
  (`carrera_partidos_base`, `carrera_goles_base`, `carrera_asistencias_base`,
  `seleccion_partidos_base`, `seleccion_goles_base`, todas NULL-ables + `check >= 0`) y la
  vista `totales_jugador` (base + lo que sume `estadisticas_partido`, agrupado por
  `partidos_jugadores.con_seleccion` para separar carrera de selección). Con NULL en la base,
  la suma da NULL sola — no hace falta lógica aparte para "sin datos".
- **`lib/motor-hitos/{tipos,index}.ts`**: `calcularHitos()` reproduce `hitosDe()`/`ESCALAS` de
  la demo — para cada jugador y cada escala activa, si hay base cargada calcula el próximo
  número redondo (`Math.ceil((v+1)/paso)*paso`) y si falta poco (`<= aviso`) genera el hito;
  para `pj`+`carrera` además intenta ubicarlo en un partido futuro concreto (el que está en la
  posición `falta-1` de los próximos partidos de ese jugador, asumiendo que juega todos).
  `ordenarHitos()` prioriza los que tienen partido conocido; `partidosConHito()` da el
  `Set<partidoId>` que usan la tarjeta y el hero.
- **`lib/repositorios/repositorio-hitos.ts`**: mismo fix de tipado que ya se vio con
  `perfiles` (`.returns<T[]>()` — esta combinación de versiones infiere `never` si no).
- **UI conectada**: `SeccionHitos` (nueva, no se renderiza si no hay hitos — igual que la
  demo), KPI "Hitos por alcanzar" de vuelta (con el conteo real, no un relleno), tag "Hito"
  en `TarjetaPartido`, el hero ahora desempata primero por hito y después por peso (como la
  demo), y el chip "Con hito" de `BarraFiltros` ya filtra de verdad (antes estaba
  deshabilitado).
- **Sin `dangerouslySetInnerHTML`**: la demo arma el contexto del hito con HTML crudo
  interpolando nombres de club — como esos nombres vienen de la API (dato externo), se
  reescribió con JSX normal (checklist de seguridad: nada de HTML crudo con datos que no son
  nuestros).
- **Verificado con un valor de prueba** (no quedó cargado): `carrera_partidos_base = 247`
  para Nahitan → la vista dio `carrera_partidos: 247` correcto → la UI mostró el hito
  ("Partido 250", faltan 3, resaltado en acento porque es inminente), el KPI pasó a 1, y se
  restauró a `NULL` al terminar. `npm run build` OK antes y después.

### 2026-09-04/05 — Sesión 2 (cont.: sync-partidos EN VIVO — Edge Function + roster real + cron)
- **Roster real cargado** (`scripts/consultar-clubes-jugadores.mjs` + `scripts/seed-clubes-jugadores.mjs`):
  6 clubes y 6 jugadores con sus IDs reales de API-Football, ubicados por plantel actual
  (`GET /players/squads`, no por búsqueda de nombre suelto — evita homónimos). Al-Qadsiah
  apareció en la API transliterado "Al-Qadisiyah FC" (el buscador de `/teams` además rechaza
  guiones). Gerardo confirmó la tabla completa antes de cargar nada.
- **Dos límites nuevos del plan free descubiertos probando de verdad** (no estaban en la
  documentación previa, hay que sumarlos a §10):
  1. `GET /fixtures` no acepta `season` reciente (solo 2022-2024) ni `next`/`last` por equipo.
  2. `GET /fixtures?date=` sí funciona, pero solo para una ventana corta alrededor de "hoy"
     (el mensaje de error del plan la indica exacta, ej. "2026-09-04 a 2026-09-06" — unos 3 días).
  Por esto la sync itera día por día con `date=`, filtrando del lado nuestro por los clubes de
  la cartera — más consultas que lo planeado en `contexto.md`, pero es lo único que el plan
  free permite. Documentado en `supabase/functions/_shared/api-football.ts`.
- **`lib/repositorios/externos/` no se usó como en `contexto.md`**: se optó por
  `supabase/functions/_shared/` (patrón estándar de Supabase para código compartido entre
  Edge Functions) para evitar depender de que el bundler de Deno resuelva imports relativos
  que salen de `supabase/functions/` — funcionó al primer intento con este patrón.
- **`supabase/functions/sync-partidos/index.ts`** — Edge Function real: trae jugadores activos
  + su club (con `id_externo`/zona horaria), las competencias catalogadas, pide los fixtures
  del día por una ventana de `SYNC_DIAS_ADELANTE` (o `?dias=` en la URL, para pruebas) días,
  filtra a los que tocan un club de la cartera, y por cada uno hace upsert de: el club local Y
  el visitante en `clubes` (aunque sean rivales recién descubiertos — la vista `proximos_partidos`
  necesita esa fila para resolver `rival_nombre`), el `partido`, y un `partidos_jugadores` por
  cada representado involucrado (puede haber 2, ej. Toluca vs Atlante). Idempotente por
  `(proveedor_externo, id_externo)`, mismo patrón manual que los scripts de seed. Protegida por
  header `x-sync-secret` (nunca pública) — deployada con `--no-verify-jwt` porque quien la llama
  es `pg_cron`, no un usuario con sesión.
- **`zona_horaria_evento` solo se completa cuando se conoce de verdad**: si nuestro club juega
  de local, se usa la zona ya guardada; si juega de visitante y el rival es nuevo (recién
  upserteado desde el fixture), esa zona queda `NULL` — nunca se inventa. Confirmado con datos
  reales: de los 5 partidos de la primera corrida, 4 son de visitante (zona `NULL`, la tarjeta
  no muestra "hora local") y 1 de local (Bragantino, zona conocida, pero coincide con la hora de
  Uruguay porque Brasil no tiene horario de verano — tampoco se muestra la línea de "hora local",
  correctamente, por ser redundante).
- **Descubrimiento operativo**: el reloj real de la Edge Function (infraestructura de Supabase)
  no coincide con el de esta sesión/máquina — iba ~1 día adelantado. En vez de perseguir el
  desfasaje, `obtenerFixturesDeVariosDias` ahora atrapa el rechazo específico del plan
  ("Free plans do not have access to...") por día y lo salta (`diasOmitidos`) en lugar de abortar
  todo el sync — la corrida termina en `estado='ok'` aunque algún día puntual haya quedado fuera
  de rango.
- **`pg_net` tiene un timeout default de 5000&nbsp;ms** — muy corto para una función que espera
  ~6,5&nbsp;s entre cada llamada a la API (límite de 10&nbsp;req/min). Se pasa
  `timeout_milliseconds := 60000` en el `net.http_post` (migración 0002). Sin esto, `pg_cron`
  cortaba la llamada antes de que la función terminara (`timed_out: true` en `net._http_response`).
- **`supabase/migrations/0002_cron_sync_partidos.sql`**: agenda `sync-partidos-diario` a las
  03:00 UTC. El secreto del header (`x-sync-secret`) se lee de **Supabase Vault**
  (`vault.decrypted_secrets`), nunca queda en texto plano en la migración — lo carga
  `scripts/configurar-vault-cron.mjs` con una consulta parametrizada (conexión directa, mismo
  patrón que `aplicar-migracion.mjs`).
- **`tsconfig.json`**: se excluyó `supabase/functions/**` — Next.js intentaba tipar los archivos
  Deno (`npm:` specifiers, `Deno.serve`, `Deno.env`) con el `tsconfig` del proyecto y fallaba el
  build. Deno los tipa aparte, al deployar.
- **Verificado de punta a punta, con datos reales** (no de prueba): `sync-partidos` invocada
  manualmente → `estado:"ok"`, 5 partidos reales insertados (Toluca vs Puebla, Bragantino vs
  Bahia, Atlante vs Atlas, Genk vs Anderlecht, Colo-Colo vs Huachipato). Login real como `alexis`
  + captura de pantalla de `/partidos`: hero elige el partido de mayor peso, KPIs correctos,
  agrupado por día en hora de Uruguay, crests/caras con iniciales (sin fotos todavía, esperado).
  Se probó también el disparo real de `pg_cron` → `pg_net` → Edge Function (no solo un curl
  manual): `net._http_response` devolvió `status_code: 200` con el mismo resultado.

### 2026-09-04 — Sesión 2 (cont.: API-Football key + `competencias`)
- **`API_FOOTBALL_KEY`** conseguida por Gerardo (dashboard.api-football.com, plan free) y puesta
  directo en `.secretos/.env` — nunca pasó por el chat ni por ningún archivo visible. Verificada
  contra `GET /status`: plan Free, cuenta activa, 0/100 peticiones usadas — sin imprimir la key
  en ningún momento (solo longitud y datos de la cuenta).
- **`scripts/consultar-ligas.mjs`** (solo lectura, permanente): pega contra `GET /leagues` por
  país (Arabia Saudita, México, Brasil, Chile, Bélgica) y por búsqueda (Libertadores,
  Sudamericana, Europa League, AFC Champions, eliminatorias CONMEBOL), con la cobertura de la
  temporada más reciente de cada una.
- **Confirmado contra la API real** (no contra la demo): Liga de Expansión MX (id `263`)
  efectivamente NO tiene estadística por jugador — la demo ya lo adelantaba como advertencia y
  quedó verificado. La Copa de Bélgica (`Beker van België`, id `147`) tiene cobertura CERO (ni
  fixtures) — Gerardo decidió no cargarla por ahora. Copa MX / Copa por México aparecen
  discontinuadas (última temporada 2019/2022) — no hay copa doméstica activa en México hoy.
- **`scripts/seed-competencias.mjs`** — carga 15 competencias con `id_externo` real: las 6
  ligas/copas domésticas de la cartera (Pro League, Liga MX, Liga de Expansión MX, Serie A,
  Primera División, Jupiler Pro League, King's Cup, Copa do Brasil, Copa Chile — 9 en realidad,
  contando ligas y copas) + 5 continentales (Libertadores, Sudamericana, Europa League, AFC
  Champions League Elite/Two) + eliminatorias sudamericanas. `cobertura` = si la API da
  estadística por jugador para esa competencia (no si da fixtures — eso casi siempre viene).
  El índice único de `id_externo` es parcial (`where id_externo is not null`), así que el
  upsert normal de PostgREST no lo infiere — el script busca por `id_externo` y hace
  insert/update a mano (mismo criterio que `seed-usuarios.mjs`). **Corrido dos veces**: la
  primera crea las 15, la segunda las detecta y actualiza sin duplicar.
- **Dos correcciones de Gerardo tras revisar lo anterior** (ver §9 para la de Atlante):
  - La Copa de Bélgica **sí tiene cobertura en API-Football — pero en el plan Pro**, no en el
    Free que se está usando. No era "cobertura cero para siempre", era "cobertura cero en
    nuestro plan actual". Sigue sin cargarse en `competencias` (no se justifica pagar el Pro
    solo por esto todavía), pero la razón documentada estaba mal — corregida acá y en el
    comentario de `seed-competencias.mjs`.
  - **Atlante (Martín Fernández) ya no juega Liga de Expansión MX: ascendió y este torneo
    juega Liga MX**, igual que Toluca. Liga de Expansión MX queda cargada en `competencias`
    igual (no molesta y puede volver a hacer falta), pero deja de ser prioridad.

### 2026-09-04 — Sesión 2 (cont.: vista `partidos` conectada a datos reales)
- **`lib/repositorios/tipos.ts`** reescrito: `PartidoProximo` pasa a ser 1:1 con las columnas
  reales de la vista `proximos_partidos` (antes era un stub con nombres inventados).
- **`lib/repositorios/repositorio-partidos.ts`** — `RepositorioPartidosSupabase implements
  RepositorioPartidos`: `listarProximos()`/`listarPorJugador()` leen la vista, filtran
  `estado != 'finalizado'` (la vista en sí no filtra por fecha/estado — es un JOIN de todos los
  partidos de cada representado; "próximos" se aplica acá, no se tocó el esquema) y mapean
  snake_case → camelCase descartando filas sin `partido_id`/`jugador_id`/`jugador_nombre`.
- **Tipado de punta a punta**: `crearClienteServidor`/`crearClienteNavegador` pasan a
  `createServerClient<Database>`/`createBrowserClient<Database>`. El repositorio tipa su cliente
  como `ReturnType<typeof crearClienteServidor>` en vez de reconstruir `SupabaseClient<Database>`
  a mano (ver §10 — no calzaban estructuralmente con la versión instalada de supabase-js).
- **`lib/partidos/utilidades.ts`**: `pesoPartido`, `claseTarjeta`, `filtrarPartidos`,
  `agruparPorDia` — mismas reglas que la demo (`peso`, `claseP`, `filtrar`), pero sobre `diaUy`
  (ya calculado por la vista en zona de Uruguay) en vez de aritmética sobre `new Date()`.
- **`lib/fechas/zonas.ts`**: + `diasDesdeHoyUy`, `etiquetaDiaUy` (Hoy/Mañana/día de la semana/
  fecha completa) y `horaCortaEnSede` (hora en la sede sin sigla de zona — la demo usaba
  CEST/BRT/…, prohibido en producción, ver arquitectura-fase1.html §3).
- **`lib/formato/valores.ts`**: + `iniciales(nombre)` para el fallback de escudo/cara.
- **`components/comunes/Escudo.tsx` y `CaraJugador.tsx`** (nuevos): imagen si hay URL, si no
  (o si falla la carga) iniciales con el mismo hash de color que `crest()` en la demo. `.cara.ph`
  (fallback de cara) se agregó a `styles/app.css` — la demo solo estilaba esa clase en `.pm`/`.res`.
- **`components/partidos/{HeroPartidoDelDia,TarjetasKpi,BarraFiltros,SeccionPartidos,
  ListaPartidos,TarjetaPartido}.tsx`** (nuevos) — la vista completa sobre datos reales.
  Diferencias documentadas frente a la demo (todas en comentarios de cabecera de cada archivo):
  sin sigla de zona horaria (solo "hora local"), sin "· país" en la competencia (la vista no lo
  expone), sin tag de "Hito" ni KPI de "Hitos por alcanzar" (motor de hitos, sesión aparte — no
  se fabrica un 0 en su lugar), sin foto de fondo del hero (no hay foto real del partido), y las
  tarjetas/hero no son cliclinks todavía (paneles, sesión aparte) — no llevan `role="button"`.
- **`EstadoSinDatos`** acepta `style` opcional (mismo patrón que la demo, que ajusta ese
  componente con estilos puntuales según dónde aparece).
- **Verificado con datos reales, no solo con la BD vacía**: se insertó una cadena de prueba
  completa (competencia, 2 clubes, 1 jugador, 2 partidos — uno hoy, uno internacional en 2 días)
  con `service_role`, se entró como `alexis` de verdad, se comprobó con screenshot que el hero
  elige el partido de mayor peso, los KPIs cuentan bien, la lista agrupa por día en hora de
  Uruguay, y el filtro "Internacional" reduce a 1 resultado — y se borró todo al terminar
  (0 filas en `partidos`/`jugadores`/`clubes`/`competencias` al cerrar, verificado con conteo).
  0 errores de consola en ambos casos (BD vacía y con datos). Nombres de prueba largos
  (`[QA] Club de Prueba`) sí solapaban el hero con el badge superior — se repitió la prueba con
  nombres de largo realista (`Toluca QA`) y no solapa: era un artefacto del dato de prueba, no
  un bug del layout.

### 2026-09-04 — Sesión 2 (auth)
- **`scripts/seed-usuarios.mjs`** (no `.ts` — ver §10): crea las 4 cuentas fijas con
  `admin.auth.admin.createUser` (`service_role`, `email_confirm:true`) y fija `nombre_completo`/`cargo`
  en `perfiles` (el trigger `handle_new_user` ya inserta la fila con nombre; acá se completa `cargo`).
  Idempotente: si el correo ya existe, lo busca con `listUsers` y solo actualiza el perfil.
  **Corrido dos veces contra el Supabase real** del proyecto: 1ª vez crea las 4, 2ª vez detecta
  que ya existían sin duplicar ni fallar. Cuentas: `maxi`/Diseñador, `pedro`/Community Manager,
  `felipe`/Administrador, `alexis`/Prueba — las 4 con contraseña `demo1234` (decisión S1).
- **`middleware.ts`** (patrón oficial `@supabase/ssr`): refresca el JWT en cookies en cada
  request, valida con `getUser()` (no `getSession()`, que no re-verifica el token), redirige
  a `/login` si no hay sesión y a `/partidos` si hay sesión y se pide `/login`. `matcher` excluye
  estáticos.
- **Guard en `app/(app)/layout.tsx`**: además del middleware, cada Server Component bajo `(app)`
  vuelve a chequear `auth.getUser()` (defensa en profundidad, mismo criterio que RLS) y trae
  `nombre_completo`/`cargo` de `perfiles` para pasárselo a `BarraSuperior`.
- **Login real**: `app/(auth)/login/page.tsx` (Server Component, mantiene `metadata`) delega el
  formulario a `components/auth/FormularioLogin.tsx` (Client Component): arma el correo
  `usuario@footballfirst.uy`, llama `signInWithPassword`, muestra estado "Ingresando…" y errores
  en lenguaje humano (`.aviso` de la demo, sin clases nuevas) — "Usuario o contraseña incorrectos."
  en vez del mensaje crudo de Supabase.
- **`BarraSuperior.tsx`** pasa a Client Component: `.who__btn` muestra nombre/cargo reales y la
  inicial; el desplegable `.drop` abre/cierra (click afuera + Escape, iguala el comportamiento de
  la demo) y "Cerrar sesión" llama `signOut()` + redirige a `/login`. "Mi perfil"/"Cambiar
  contraseña"/"Notificaciones" quedan `disabled` (paneles, sesión aparte). 4 íconos nuevos en
  `Ico.tsx` (`persona`, `candado`, `campana`, `salir`), copiados 1:1 del dropdown de la demo.
- **Verificado end-to-end** (no solo `npm run build`): `signInWithPassword` con la clave **anon**
  (mismo camino que el navegador) para las 4 cuentas + lectura de su propia fila de `perfiles`
  bajo RLS — las 4 devuelven `nombre_completo`/`cargo` correctos. Middleware probado con `curl`:
  `/partidos` sin sesión → 307 a `/login`; `/login` → 200. Script de verificación temporal, no
  quedó en el repo.
- **Feedback de Gerardo tras probar el login** → se agregó el botón de "mostrar/ocultar
  contraseña" en `FormularioLogin.tsx` (íconos `ojo`/`ojoCerrado`, nuevos, no vienen de la demo).
  Como la demo no tenía este estado, el CSS nuevo (`.campo__envoltorio`, `.campo__ojo`) se puso en
  **`styles/app.css`** (archivo nuevo, mismos tokens) en vez de tocar `styles/demo.css` — así
  `demo.css` sigue siendo la copia bit a bit de la maqueta. Se confirmó con Gerardo que el menú de
  usuario (Mi perfil/Cambiar contraseña/Notificaciones) y el botón de tema siguen deshabilitados
  **a propósito** (sesiones aparte, ya en el pendiente §5) — no son bugs.
  Verificado con `browser-automation`: click alterna `#pass` entre `type="password"`/`"text"`, 0
  errores de consola, screenshot del formulario OK.

### 2026-09-03 — Sesión 1
- Claude leyó `planeacion/contexto.md` y creó esta bitácora.
- Gerardo colocó `planeacion/demo-fase1.html` (UTF-8 intacto). Claude la leyó completa
  (1229 líneas): 3 vistas, login full-screen, buscador ⌘K, tema claro/oscuro, panel lateral,
  toasts; tokens `:root` + `[data-theme="dark"]`; lógica mock (`LIGAS`, `JUGADORES`, `PARTIDOS`,
  `ESCALAS`).
- **`planeacion/sistema-diseno.md`** — sistema derivado 1:1 de la demo: regla de split
  tokens.css/demo.css, color (claro+oscuro), tipografía, espaciado, radios, sombras, movimiento,
  13 componentes, accesibilidad, responsive, CSS listo para pegar, checklist de fidelidad.
- **`planeacion/alcance-funcionalidades.md`** — Fase 1 = 20 funcionalidades (conectar la demo a
  Supabase real + auth + zonas + motor de hitos + 3 Edge Functions + RLS + deploy) con criterio
  de terminado por bloque; Fase 2 = CRM + imágenes + notificaciones; fuera de alcance; validación.
- **`styles/tokens.css`** y **`styles/demo.css`** extraídos byte a byte de la demo (líneas 11–39
  y 40–411) con `sed`. Solo se agregó un comentario de cabecera; cero cambios de valores/clases.
- **`supabase/migrations/0001_esquema_inicial.sql`** — escrita según `contexto.md` §5: extensiones,
  10 enums, trigger `set_updated_at`, `perfiles` + alta automática (`handle_new_user`) + helper
  `es_usuario_activo()`, 11 tablas de dominio, `escalas_hito` con seed de las 5 escalas de la demo,
  `sincronizaciones`, estructura CRM Fase 2 (solo tablas), índices + claves naturales de upsert,
  RLS (enable en todo + políticas), vistas `proximos_partidos` y `agenda_anual`, jobs `pg_cron`
  como plantillas comentadas. **NO ejecutada** (no hay proyecto Supabase ni Postgres local).
- **Andamiaje Next.js 14** en la raíz del repo: `package.json`, `tsconfig`, `next.config.mjs`,
  `.gitignore`, `.eslintrc.json`, `.env.local.example`, `README.md`. `app/` con layout raíz
  (CSS + fuentes por `<link>` + `<symbol id="ff">`), shell `(app)/layout.tsx`, vistas
  partidos/calendario/jugadores + `jugadores/[jugadorId]`, `(auth)/login`, redirect `/`→`/partidos`.
  `lib/fechas/zonas.ts`, `lib/formato/valores.ts`, clientes Supabase `@supabase/ssr`,
  `lib/repositorios/tipos.ts`. Componentes `Ico`, `EstadoSinDatos`, `BarraSuperior`, `Nav`.
- **Verificado:** `npm install` (344 paquetes) + `npm run build` OK (8 rutas). Smoke test:
  `/partidos` 200 (renderiza `.d1` + fecha en hora UY + `.sinDato`), `/` 307→`/partidos`,
  `/login` 200. Nav y marca funcionan; buscador/tema/menú/form quedan como stub deshabilitado.

### 2026-09-03 — Sesión 1 (continuación: Supabase)
- Gerardo pasó las credenciales del proyecto Supabase ya creado (`thplgzufenxrzegwfxkg`).
  Todo en **`.env.local`** (gitignored, verificado con `git check-ignore` y `git status`).
- Se agregó `pg` y `supabase` (CLI) como devDependencies, y `scripts/aplicar-migracion.mjs`
  (runner con conexión directa `db.<ref>.supabase.co:5432`, SSL, lee `.env.local`).
- **Migración `0001` aplicada** con `npm run migracion supabase/migrations/0001_esquema_inicial.sql`.
  Verificado contra la BD real:
  - 16 tablas (11 dominio + 5 CRM Fase 2), 2 vistas (`proximos_partidos`, `agenda_anual`,
    ambas consultables, 0 filas).
  - RLS activa en **todas** las tablas de `public`; 17 políticas.
  - 10 enums propios creados; `security_invoker` y `unique nulls not distinct` OK (Postgres 17.6).
  - `escalas_hito` con las 5 escalas de la demo.
- Decisión: contraseña de las 4 cuentas = **`demo1234`** (confirmada por Gerardo).
- APIs etapa 1 = planes **free**. Única key a conseguir: **API-Football free**
  (dashboard.api-football.com, 100 req/día) → `API_FOOTBALL_KEY`. ESPN, TheSportsDB y
  Wikidata no requieren key. No urge (se usa en la sync, Sesión 3).

### 2026-09-03 — Sesión 1 (continuación: secretos + tipos-db)
- **Los secretos se movieron a `.secretos/`** (carpeta dot, ignorada entera por `.gitignore`
  con `/.secretos/`). Contiene `.env` (todas las variables) y `notas.md` (recordatorios de
  rotación/vencimiento). Ya no hay `.env.local`.
- `next.config.mjs` y los scripts cargan las variables con **`process.loadEnvFile('.secretos/.env')`**
  (Node ≥ 20.12, sin dependencia). `try/catch` en el config para que Vercel (sin archivo) no falle.
- Gerardo pasó un **`SUPABASE_ACCESS_TOKEN`** (`sbp_…`, vence **2026-12-31**). Con eso:
  `scripts/generar-tipos.mjs` (`npm run tipos:db`) genera **`lib/supabase/tipos-db.ts`**
  (~39,6 KB) vía `supabase gen types --project-id … --schema public`, sin Docker.
- Verificado: `npm run build` OK con el nuevo config; `process.loadEnvFile` carga las 6+
  variables; conexión directa a la BD OK.
- `.env.local.example` y `README.md` actualizados para apuntar a `.secretos/.env`.

## 5. Pendiente / próximos pasos

### 🏁 Reunión de cierre con la agencia (2026-10-01, dictado por Gerardo 2026-10-02)
> La agencia ya está usando la web y hasta ahora no reportó fallas. Estos son los últimos puntos para
> dar por terminado el proyecto. Regla 0: se acuerda el enfoque de cada uno antes de codear.

1. **Calendario de Contenido: tarjetita flotante con el texto completo.** En algunas celdas el texto
   se corta y no se lee la fecha completa. Agregar una tarjeta flotante (al pasar el mouse en
   escritorio / al tocar en celular) con la información completa del evento. — **pendiente**
2. **Recuperar contraseña en el login** (ya anotado en "🔑 Recuperar contraseña", más abajo): pasa de
   "en espera" a **entra en el cierre**. Falta definir con Gerardo el correo remitente. — **pendiente**
3. **Manual de operación.** Documento para la agencia que explique cómo se opera la web y, en
   particular, **dónde se usa la API de pago (SportMonks) y dónde las gratis (API-Football Free,
   ESPN)**: qué función/sync usa cada una, para qué datos y qué pasa si una se cae. — **pendiente**
   - **Notas para el manual (Gerardo, 2026-10-05):** se arranca cuando queden SOLO los puntos de cierre. Incluir:
     rutina diaria — **revisar la web cada mañana** (todas las fuentes ya corrieron a las 04:00 UY: API-Football
     00:00, SportMonks 00:30, ESPN 04:00); lo que aparece ese día con ⚡ es de último momento. Detallar qué da la API
     de pago (SportMonks: 5 ligas, convocatoria, estadísticas) y qué dan las gratis (ESPN: copas, Uruguay, selección,
     amistosos a veces; API-Football: ventana de solo hoy + mañana) — la agencia ya sabe que los amistosos NO vienen
     en la de pago y que en las gratis la ventana es corta. Explicar la campanita (avisos), Cancelado con motivo y el
     cierre de sesión a las 12 h. **NO** incluir lo de IPs fijas (tema técnico interno).
   - **Borrador preliminar HECHO 2026-10-05:** `planeacion/instructivos/manual-operacion.html`, publicado (privado) en
     https://claude.ai/artifact/98QHDgkndyanqfMaLCFnRX . Falta: revisión de Gerardo, canal/horario de contacto de Mazdesign,
     actualizar la sección de contraseña cuando esté "¿Olvidaste tu contraseña?", y PDF para la agencia (como el de tickets).
   - **PDF hecho 2026-10-05:** `planeacion/instructivos/Manual-Operacion-Football-First.pdf` (6 págs., Chrome headless con
     `@media print`). Gerardo lo pasa a su socio para comentarios. **Al cierre del proyecto: borrar la cuenta de Prueba
     (Alexis)** — Gerardo, 2026-10-05; ya no figura en el manual.

**Pedido de la agencia (dictado por Gerardo 2026-10-08): conteo mensual de diseños para el pago del Diseñador.**
- Período del **6 de cada mes al 5 del siguiente** (actual: 6 oct – 5 nov). Cuenta los **completados**: Match Day
  (casilla Completado) + pedidos fuera de Match Day (tickets a mano de partido y de fecha). Cancelados y vencidos sin
  hacer no cuentan.
- Decidido por Gerardo: el período lo define **el día en que se tildó Completado** (1a); **en vivo**, sin congelar
  (2a: "mes pagado ya no hay reclamación, se firma de pagado y listo"); lo ven **solo Diseñador y Administrador**.
- Recuadro arriba del Calendario (Match Day N · Pedidos N · Total N → Ver detalle; **sin** "quedan N pendientes") +
  página de detalle por período con lista, totales por jugador y links a los períodos anteriores (desde 6 sep – 5 oct).
- **✅ IMPLEMENTADO 2026-10-08 (falta aplicar 0044 + push):** RPC `conteo_disenos(desde, hasta)` (0044, security definer,
  42501 para CM/Prueba); `lib/conteo/periodos.ts` (6→5, clave = mes de inicio) + `conteo-disenos.ts`; recuadro
  `ConteoPeriodo` en /calendario; página `/conteo/[periodo]` (KPIs, por jugador, lista, períodos con link fijo); `/conteo`
  → período en curso. Tests: 220 unitarios + 53 de base (3 de 0044) OK. Prueba con datos reales (rollback): 6 sep–5 oct
  = 3 Match Day + 1 pedido (ticket de Abel, completado por la migración 0030 → sin "Por"); 6 oct–5 nov = 3 Match Day.
  De paso: `partidoEnDias` del test saca al jugador de partidos reales de ese día (fallaba si tenía partido mañana).
- **⏸ PENDIENTE (Gerardo consulta a la agencia, 2026-10-09):** Gerardo cuenta por **fecha del partido**: Uruguay vs India
  (partido 6/10, Completado tildado 5/10 16:17) para él es de octubre; con la regla 1a cae en 6 sep–5 oct. Gerardo pregunta
  a la agencia si ese mes ya se pagó; según la respuesta se pasa a **1b (fecha del partido / fecha del evento en pedidos)**
  o se deja como está. Si se cambia: migración nueva con `create or replace function conteo_disenos` (o editar 0044 si
  todavía no se aplicó). También aclarar cuál es "la solicitud" que menciona: en la base el único pedido a mano es el
  "Cumpleaños de Peñarol" de Abel (29/09).
- Commit `5f07da3`: título del panel del partido con cada escudo junto a su equipo (pedido de Gerardo 2026-10-09).
- **✅ En producción 2026-10-09:** 0044 aplicada (verificada: anon → permission denied), push hecho; QA de Gerardo OK
  (recuadro del conteo, detalle, escudos del panel).
- **📌 PARA MAÑANA (Gerardo, 2026-10-09):** en el recuadro del Calendario, el botón "Ver detalle" queda pegado al otro
  extremo de la página (`.cnt__ver { margin-left: auto }` en app.css) → acercarlo a los totales.

**Pedidos del fin de semana 03–04/10 (dictados por Gerardo 2026-10-05):**

4. **Pregunta: ¿cómo trata SportMonks los amistosos?** El amistoso Monterrey vs Toluca (sáb 3/10, 23:30 UTC)
   no apareció hasta el mismo sábado. **Investigado 2026-10-05 (solo lectura):**
   - SportMonks Starter NO los trae: los amistosos de clubes son otra "liga", fuera de las 5 del plan
     (`/fixtures/between/…/967` no lo tiene; `/leagues/search/friendl` → sin acceso).
   - Los trajo API-Football ("Friendlies Clubs", liga 667) con su ventana corta de ~3 días: Toluca creado el
     3/10 03:00 UTC (el mismo día), Genk vs Fortuna Sittard (3/10) creado el 2/10. Ambos con ticket automático
     que nace vencido; quedan sin competencia, sin estadio y en "programado" (sin resultado).
   - ESPN (`club.friendly`, gratis) tenía el de Genk pero NO el de Toluca; para las próximas 3 semanas no
     anuncia ningún amistoso de nuestros clubes. Conclusión: ninguna fuente da amistosos con anticipación
     (se arreglan con pocos días); a lo sumo ESPN sumaría alguno 1–2 días antes.
5. **Casilla "Cancelado" en el ticket de Match Day** (pedido del Diseñador): un jugador pidió no hacer el
   Match Day de un amistoso. Hoy solo existen Pendiente (fija) y Completado (`disenos_partido`, 0030); un
   ticket así queda pendiente/vencido para siempre. — **pendiente de acordar** (quién la marca, color, dónde).
   - **Respuestas de Gerardo (2026-10-05):** la marcan **todos** (Admin, CM y Diseñador) y **con nota del
     motivo** obligatoria; va en **Tickets y en el panel del partido**. Amistosos: SÍ llevan diseño (el de Toluca
     se hizo) → **señal "de último momento"** en los partidos que aparecen con poca anticipación (a definir:
     ¿siguen con ticket? Gerardo escribió "sin ticket" — confirmar). **Aclarado:** siguen CON ticket (nunca nacieron sin
     ticket: nacían vencidos) + señal.
   - **✅ IMPLEMENTADO 2026-10-05 (sin commitear, falta aplicar 0040):** migración `0040_match_day_cancelado_y_ultimo_momento.sql`
     (columnas `cancelado` + `motivo_cancelacion` en `disenos_partido`; RPC `diseno_partido_cancelar`; `diseno_partido_marcar`
     respeta el cancelado; vista `tickets_match_day` con estado 'cancelado', `ultimo_momento` = partido creado después de
     día − 2, y en ese caso vence el MISMO día del partido). Front: 4° estado del semáforo "Cancelado" (gris, "–", chip
     tachado en el calendario); casilla Cancelado con campo de motivo en Tickets y en el panel del partido ("Cancelado por
     X" + "Motivo: …"); señal "⚡ Último momento" en Tickets, panel y tarjetas de /partidos. Tests: 212 unitarios + 50 de
     base (4 nuevos de 0040, aplicada dentro de transacción con rollback) OK; tsc + lint OK.
   - **0040 aplicada por Gerardo y verificada** (Toluca y Genk del 3/10 = último momento). Commits `fe7eac4`, `364482d`.
   - **Feedback de Gerardo probando en prod (2026-10-05) → commits `6261e31`, `6246b3b`:** casillas Completado/Cancelado
     también en la tarjeta de /partidos (al lado del semáforo); Cancelado en gris más oscuro; bandera de India (y 8 rivales
     más) — la sync de ESPN creaba rivales sin escudo, ahora lo guarda (`escudoEspn`) + 0041; **opción 1 de amistosos:**
     `club.friendly` de ESPN para los 6 clubes de Match Day + competencia "Amistoso de clubes" (ESPN y API-Football 667).
     **Falta:** Gerardo aplica 0041, deploy de `sync-espn-uruguay`, `git push`; Claude verifica.
   - **0041 aplicada + deploy + push (Gerardo); verificado 2026-10-05:** India con bandera, 2 competencias "Amistoso de
     clubes", amistoso de Toluca con competencia; disparo manual de `sync-espn-uruguay`: ok, 53 s, 15 partidos, trajo el
     amistoso de Genk (3/10) desde ESPN. ⚠️ Pendiente chico: si un partido llega primero por API-Football y el Diseñador
     lo marca, y después lo trae ESPN, `proximos_partidos` prefiere el de ESPN (prioridad 0033) y la marca de
     `disenos_partido` queda en el otro id → el ticket vuelve a pendiente. Mismo riesgo que ya existía con las copas.
   - **Commit `5261f4b`:** avisos del sistema → campanita con contador en la barra (solo Admin), ya no cartel arriba de
     cada vista; cierre de sesión tras **12 h sin uso** (decidido por Gerardo): cookie `ff_actividad` en el middleware,
     `signOut({ scope: 'local' })`, `/login?motivo=inactividad` con aviso. Probado sin sesión con curl (redirige, borra
     la marca, aviso solo con el motivo); con sesión real NO probado (sin credenciales) → probar en prod.
   - **✅ QA EN PRODUCCIÓN OK (Gerardo, 2026-10-05):** campanita, casillas en tarjetas de /partidos, Cancelado (gris +
     motivo + último momento), tarjeta flotante en el calendario del celular, escudos (India, Pachuca, Botafogo, Gent).
     Claude verificó sin sesión: redirección + borrado de `ff_actividad` y aviso de inactividad en /login. 0042 aplicada.
     Falta: probar el cierre real a las 12 h (Gerardo, en el celular).
   - **Escudos:** 0042 (aplicada y verificada) = 12 clubes de API-Football desde su CDN (verificados 200). Gerardo busca
     los 5 de ESPN sin escudo: Al Gharafa, Al Shamal, Neftchi Fergana, Pakhtakor Tashkent, Shabab Al-Ahli.
   - **Abiertos (preguntas a Gerardo):** sesión que sigue abierta a los 3 días en el celular (Supabase no vence la sesión
     por defecto; propuesta: cierre por inactividad en el middleware, falta definir horas); carteles de avisos en celular
     (son del Administrador y se van solos cuando vuelva API-Football); "juegos de Contenido no abren nada en celular"
     (la tarjeta flotante de `fe7eac4` lo resuelve en el calendario cuando se haga push — confirmar si era eso).
   - **Tarjeta flotante del calendario (punto 1 del cierre): ✅ IMPLEMENTADA 2026-10-05** (`components/calendario/TarjetaFlotante.tsx`),
     falta QA en navegador.
6. **🐞 URGENTE (2026-10-05): cuenta de API-Football SUSPENDIDA desde el 03/10 ~05:00 UTC.** Cartel del
   Administrador: "partidos de copas y selección no se actualiza desde el 03/10" y "estadísticas … desde el 02/10".
   Todas las corridas desde entonces: `{"access":"Your account is suspended, check on https://dashboard.api-football.com."}`
   (también `GET /status` con la clave actual f8fc…). No es un fallo pasajero: reintentar no lo arregla. Causa
   probable (hipótesis): 2 cuentas gratis (la clave vieja dae1… era de otra cuenta) → API-Sports permite 1 cuenta
   free por persona. Gerardo revisa el dashboard. Dato: la ventana real del plan free es **hoy + mañana (UTC)**
   (`dias_omitidos` de cada corrida), la sync corre a las 03:00 UTC = 00:00 UY.
   - **Soporte de API-Football (2026-10-05):** confirmó motivo 1 (cuenta free duplicada) y riesgo 2 (IPs
     compartidas de Supabase Edge Functions → puede volver a suspenderse, incluso con plan pago). Gerardo dejó
     su mail; el equipo de soporte borra la cuenta duplicada y reactiva la actual. **Se mantiene la clave
     actual (f8fc…)**, no hay que cambiar secrets. Decidido: esperar la reactivación; si se vuelve a suspender →
     proxy con IP fija (Fixie/QuotaGuard; primero probar que el runtime de Edge Functions acepte proxy) o VPS.
     Al reactivarse: Claude verifica la corrida siguiente en `sincronizaciones` y que el cartel desaparezca.

### 📋 Cambios pedidos por la agencia (reunión 2026-09-29, dictados por Gerardo 2026-09-30) — ronda final
> Se anotan tal cual los dicta Gerardo; NO se codea hasta tener la lista completa y acordar cada punto (Regla 0).

> **Estado 2026-09-30 (rama `match-day-auto`, migración `0030` aplicada):** ✅ puntos **1, 2, 3 y 5**
> hechos y probados en dev (QA con Felipe y Maxi: tildar/destildar Completado se guarda en
> `disenos_partido` y el chip del calendario pasa rojo → verde → rojo; Admin ve la casilla
> deshabilitada; Copiar deja en el portapapeles equipos + fecha + hora UY/local + estadio;
> filtros Todos/Match Day/Contenido; `/calendario-general` redirige a `?f=contenido`; 390 px sin
> scroll lateral). Tickets automáticos = solo partidos de Match Day, uno por jugador, desde
> `match_day_desde()` = **2026-09-30**, vencen 2 días antes. Las fechas de Contenido y de First van
> al calendario sin ticket ni color. Nav: Partidos · Calendario · Jugadores · Tickets.
> ✅ Revisión final (0 críticos; 4 arreglos con test), merge a `main`, push y **QA en producción OK**
> (2026-09-30: tildar/destildar, chips ●/✓/!, Copiar, filtros, redirección, 390 px). Pendientes chicos
> de la revisión: partido suspendido pasa a vencido (migración nueva); revocar RPC viejos
> `ticket_entregar/aprobar/devolver/publicar`; colores mezclados en chip con ticket manual + semáforo;
> "No se pudo copiar" en verde; foco al tildar en Tickets; casilla "Pendiente" sin nombre del jugador.
> **Ajuste de Gerardo (2026-09-30):** el botón Copiar lo ve SOLO el Diseñador (Maxi); Admin y CM no.
> Pendientes: 6 (Excel de fechas), 10 (listas de Gerardo).
>
> **Puntos 4 y 9 — ✅ hechos (2026-09-30, rama `espn-uruguay`, migraciones `0031` + `0032` aplicadas).**
> Spec `planeacion/specs/2026-09-30-espn-uruguay.md`, plan `planeacion/plans/2026-09-30-espn-uruguay.md`.
> - Edge Function `sync-espn-uruguay` (ESPN, gratis): Peñarol y Nacional (liga uruguaya + Libertadores +
>   Sudamericana) y la selección (amistosos, Eliminatorias, Copa América, Mundial). Cron 07:00 UTC
>   (04:00 UY). Avisa en el cartel del Administrador si no corre bien en 36 h (`espn/partidos`).
> - Contenido: los partidos de Peñarol quedan vinculados a Abel y Franco; los de Nacional a Martirena y
>   Silvera (se recalcula en cada corrida por `club_actual_id`). ESPN publica ~2 fechas adelante en uru.1.
>   Copa AUF: ESPN no la tiene.
> - Selección: vista `partidos_seleccion`; chip **Selección** en /partidos y en el calendario, también en
>   Todos. Sin ticket ni color, no abre panel.
> - **Convocatoria a mano (0032):** Admin o CM tildan "Convocado: Nahitan" en la tarjeta de Uruguay → el
>   partido pasa a Match Day con su cara ("Uruguay vs India · con la selección") y ticket automático para
>   Maxi. En Todos se ve una sola vez. API-Football nunca trajo esos partidos (0 filas `con_seleccion`).
> - Verificado: corrida local de la función (7 partidos, idempotente) y QA en dev con Felipe, Maxi y Pedro.
> - ✅ **En producción (2026-09-30):** merge a main + push + deploy de `sync-espn-uruguay` (Gerardo). Disparo manual
>   de la función deployada: ok, 7 partidos, 0 errores. QA en prod OK (Selección, Contenido, convocatoria de Nahitan
>   por Pedro → Match Day con cara + ticket de Maxi, calendario, 390 px) y destildado al final.
> - Pendientes chicos de la revisión final: orden local/visitante del chip de la selección ("India vs Uruguay") vs
>   la tarjeta; casilla de convocatoria sin re-sincronizar si otro la cambia; etiquetas "Convocado: Nahitan" sin
>   rival; div vacío sin convocables; competencia faltante sin aviso; Corea/Japón sin zona horaria.

1. **Ticket de partido: casilla "Terminado" para el Diseñador.** En el ticket, un checkbox que
   el Diseñador marca cuando el diseño está terminado. Motivo: el Administrador y el Community
   Manager solo quieren estar pendientes de que los tickets estén abiertos, próximos a vencer o
   vencidos sin entregar — no de revisar cada paso.
   - A aclarar: ¿reemplaza al ciclo actual (Entregar → Aprobar/Devolver → Publicar) o se suma?
     ¿sigue haciendo falta el link de Dropbox? ¿aplica también a los tickets de fecha (ficha)?
2. **Match Day: todo partido es un ticket de entrada (automático).** Cada partido de Match Day
   nace con su ticket ya iniciado: es un diseño que hay que hacer, sin que nadie lo cree. Entrega
   mínima: 2 días antes (puede cambiar). El ticket de partido muestra **dos casillas**:
   - **Pendiente** — marcada desde el inicio.
   - **Completado** — vacía; la marca el Diseñador cuando termina (= punto 1).
   Al subir el diseño, el Diseñador **cierra el ticket**. Así se maneja Match Day (sin el paso de
   revisión/aprobación, según se entiende — confirmar).
   - A aclarar: ¿uno por partido o uno por jugador del partido (Toluca vs Atlante tiene 2 jugadores)?
     ¿"subir el diseño" = pegar el link de Dropbox? ¿desde cuándo se generan (todos los próximos
     partidos o solo los de la ventana cercana)? ¿qué pasa con los tickets de partido que ya se
     crean a mano hoy (se elimina el botón "Crear" del partido)? ¿partido tentativo (> 90 días)
     también genera ticket? ¿partido cancelado/reprogramado?
   - **Respuestas de Gerardo (2026-09-30) a los puntos 1, 2 y 5:**
     - Colores: **rojo = pendiente**, **verde = terminado**, **amarillo = vencido**.
     - **Un ticket por jugador** (si en un partido juegan 2 representados, son 2).
     - El Diseñador sube el diseño a Dropbox y marca **Completado**; **no hace falta pegar el link**.
     - **Las fechas de Contenido también nacen como ticket automático**, igual que los partidos.
3. **Ticket de partido: botón "Copiar" los datos clave.** Copia al portapapeles SOLO el texto
   crítico — horario local, horario de Uruguay, estadio y los equipos — para que el Diseñador lo
   pegue directo en Photoshop sin tipear. Botón con el ícono estándar de copiar (dos hojas
   superpuestas). **Ícono aprobado por Gerardo (2026-09-30):** dos hojas superpuestas (la de atrás
   asomando arriba a la izquierda), SOLO el ícono — el círculo gris de fondo NO va (aclaró
   Gerardo). Dibujarlo como SVG de línea en `Ico.tsx` (`copiar`), mismo estilo que el resto.
   - A aclarar: formato exacto del texto (orden y renglones), ¿incluye fecha, competencia y
     ciudad? ¿aviso "Copiado" al tocar? ¿también en el detalle del partido o solo en el ticket?
4. **Filtro "Contenido": partidos de TODOS los jugadores solo-Contenido, con APIs gratis.** Hoy
   solo aparecen los de Aguirre (Liga MX, SportMonks pago). Sumar los de los 4 uruguayos (Abel
   Hernández y Franco Romero — Peñarol; Gastón Martirena y Maxi Silvera — Nacional) usando fuentes
   gratuitas. La agencia sabe que esas fuentes no son de pago (menos datos/menos confiables).
   - Nota: **Aguirre posiblemente sale del roster** — sin confirmar; Gerardo avisa con tiempo.
   - A investigar (spike): ESPN tiene la liga uruguaya (`uru.1`) y ya hay `sync-fixtures-espn`;
     ver si trae fixture y resultados de Peñarol/Nacional y si alcanza para estadísticas (goles,
     minutos) o solo para el calendario de partidos. Ver también copas (Libertadores/Sudamericana).
   - **Spike ESPN (2026-09-30): SÍ sirve.** `uru.1` trae los próximos partidos de Peñarol (2683),
     Nacional (2684) y Liverpool (5492) con fecha y estadio (ESPN publica ~2 fechas adelante).
5. **Calendarios = panorama del mes con color por estado.** El Administrador y el Community
   Manager quieren abrir el calendario y ver de un vistazo qué está **pendiente**, qué está
   **terminado** y qué está **vencido**.
   - **Calendario Match Day:** todos los partidos (cada uno es un ticket, punto 2), cada uno con
     el color de su estado.
   - **Calendario general (Contenido):** lo mismo con todas las fechas de los jugadores
     (cumpleaños, aniversarios…), cada una con el color de si ya está hecha o no.
   - Si después quieren pedir algo puntual (una aclaración, una pieza extra), crean un ticket como
     ya se hace.
   - Los colores de cada estado los define Gerardo en un punto siguiente.
   - A aclarar: ¿cada fecha de Contenido también nace como ticket automático (como los partidos)?
     Si no, ¿de dónde sale su estado "hecha / no hecha"? ¿Cuánto antes vence una fecha de Contenido?
6. **Excel nuevo de la agencia con TODAS las fechas → reemplaza las fechas actuales.** La agencia
   mandó `WebFirst/calendario first.xlsx` (12 hojas: `@first` + una por jugador, los 11 del roster).
   **Alcance (aclarado por Gerardo 2026-09-30):** SOLO reemplaza las fechas de los jugadores (Match
   Day y Contenido); todo lo demás de `Datos de jugadores y clubes.xlsx` queda como está. Las fechas
   de First se agregan y alcanza con que aparezcan en el calendario (no es prioridad). Trae:
   - **Una pestaña por jugador** con todas sus fechas (ej.: aniversario de un título/copa de
     Nández, etc.). Reemplaza las fechas que teníamos cargadas: "en este archivo viene todo".
   - **Una hoja de fechas de First (la agencia):** cumpleaños de empleados, días especiales a nivel
     mundial (ej.: Día del Diseñador Gráfico), etc.
   - **Aguirre no tiene nada** en el archivo (posiblemente sale): para él se dejan las fechas que
     ya teníamos.
   - Esto es el "paquete completo" que se esperaba para el importador del Excel (memoria: construir
     una vez, no a pedazos). Releer el Excel al cargar y verificar en la base después (§10b).
   - A aclarar al ver el archivo: tipos de fecha nuevos (títulos, etc.) y cómo se muestran; dónde
     van las fechas de First (¿Calendario general, otra vista, /partidos?); si las fechas de First
     también llevan ticket/estado (punto 5); si hay fechas que no se repiten cada año.
   - **Análisis del archivo (Claude, 2026-09-30, solo lectura):** grilla por hoja (días 1–31 × meses);
     cada celda = texto libre, a veces con el año entre paréntesis. **114 fechas**: @first 31, abelito
     21, nández 13, fede pereira 12, martirena 8, javi 7, franco 7, maxi 4, kevin 4, martín 4, nacho 3,
     aguirre 0. Tipos: 44 aniversarios de club/logro, 22 cumpleaños del jugador, 15 familia (hijos,
     parejas, casamientos), 11 títulos ("campeón…"), 4 debuts, 2 días del hincha, 1 gol, 15 días
     generales (en @first: Año Nuevo, Día del Diseñador, Navidad…). Todas se repiten cada año.
   - **@first mezcla** días generales + cumpleaños de jugadores + aniversarios de clubes (que ya están
     en las hojas de cada jugador) + "cumple chino rochet" (¿alguien del equipo?). Propuesta: de @first
     tomar solo lo que NO es de un jugador (días generales y equipo) para no duplicar.
   - **Inconsistencias a confirmar con la agencia:**
     a) Abel: su hoja dice "cumple abelito (1990)" el **6/8**; @first y la base dicen **8/8**.
     b) Sin cumpleaños propio en su hoja: **Martirena** (base: 5/1) y **Martín Fernández** (base: 8/5).
     c) Sin aniversario de su club ACTUAL: **Javi** (Colo-Colo, 19/4) y **Nández** (Al-Qadisiyah).
     d) Debuts: el Excel solo trae los de Nández (1/3 y selección 8/9) y Martirena ("debut con
        Nacional" 30/8, distinto del debut profesional de la base 24/3). Faltan los demás debuts y
        debuts en selección que hoy muestra la app (Abel sel. 11/8, Kevin sel. 9/9, Nacho debut 3/7…).
     e) Nacho: "aniversario Red Bull Bragantino" 8/1 — la base tiene 1/1/2020 (dato malo nuestro; el
        del Excel es el correcto) → se corrige.
     f) Errores de tipeo a limpiar al mostrar: "aniversairo", "atalnte", "cebut mundial", "cumpleños",
        "debút".
   - **Decisión que falta (Gerardo):** "reemplazar" literal borraría (b), (c) y (d). Propuesta de
     Claude: el Excel manda y se carga todo; las 4 fechas automáticas de hoy (cumpleaños, club
     actual, debut, debut selección) quedan SOLO donde el Excel no tiene esa fecha; si chocan, gana el
     Excel. Para Aguirre se deja lo actual.
   - **✅ Decidido por Gerardo (2026-09-30):** se combinan. Si el Excel NO trae un dato que nosotros sí
     tenemos, queda el nuestro junto con los del Excel; si se repite, gana el del Excel de la agencia.
     Consultas (a)–(f) enviadas a la agencia por Gerardo (texto armado 2026-09-30); falta su respuesta.
   - **✅ EN PRODUCCIÓN 2026-10-01** (commit `fc1aa97`; `0036` aplicada por Gerardo; verificado en la base: 99 filas,
     72 fechas_agencia en 2026; QA en prod con `felipe`: Contenido y Todos muestran las fechas, Match Day no, Fechas
     señaladas "Fecha de la agencia", /partidos con las tarjetas, 390 px sin scroll lateral). Nombres: 0039 (aplicada y
     verificada) → nombre completo + apodo entre comillas: 'Federico Pereira "Fede", Gastón Martirena · …'.
   - **✅ 0037 aplicada y verificada (2026-10-01):** Abel `fecha_nacimiento` = 1990-08-06 (Gerardo: manda el Excel);
     fechas de la agencia solo desde el año del hecho (0 antes de su año).
   - **✅ ARREGLADO con 0038 (aplicada y verificada 2026-10-01):** 196/196 fechas fijas de ambas vistas con el mismo
     mes/día que la base en 2025–2028; Abel 6/8 también en 2028.
   - **(histórico) 🐞 Hallado 2026-10-01, viejo — desde 0001:** la proyección de cumpleaños/aniversarios en
     `agenda_anual` y `agenda_contenido` suma "días desde el 1/1" → en años bisiestos corre un día todo lo que cae
     después de febrero (Abel 2028 → 5/8). No afecta 2026–2027. Arreglo: proyectar con
     `make_date(y, mes, dia)` (29/2 → 1/3) en los 4 bloques de ambas vistas; nueva migración. Tabla `fechas_agencia` (99 filas: 16 de First + 83 de jugadores;
     las otras 15 de @first repiten hojas de jugadores). Las que repiten una fecha nuestra (cumpleaños, debuts,
     aniversario del club ACTUAL) se guardan con ese tipo y `fecha_agencia()` hace que la vista use la del Excel
     (en la práctica solo cambia Abel → 6/8; el resto coincide). El resto = fuente nueva `fecha_agencia` en
     `agenda_contenido`: "Nández · Cumple Matilda (hija)", "First · Día del Diseñador Gráfico"; si varios jugadores
     comparten la fecha va UN chip ("Aniversario Liverpool" con Martirena, Fede, Kevin y Martín); con año →
     "(N años)". Sin panel al clic, sin ticket ni color. Bragantino fundación → 1928-01-08. La FICHA de Abel sigue
     diciendo 8/8 (`jugadores.fecha_nacimiento`): @first del mismo Excel dice 8/8 → esperar respuesta (a) de la agencia.
   - **(histórico) RETOMAR AQUÍ (cierre 2026-09-30):** Gerardo dijo NO esperar a la agencia: manda el Excel; lo nuestro queda
     donde el Excel no tiene. Claude propuso diseño (falta el OK de Gerardo, luego spec → plan → implementar):
     1) tabla nueva "fechas de la agencia" cargada por migración (jugador o First, día, mes, año, texto limpio);
        de @first solo lo que NO es de un jugador (días generales + equipo, incl. "cumple chino rochet");
     2) van a Contenido + Todos + Fechas señaladas; chip "Nández · Cumple Matilda (hija)" / "First · Día del Diseñador";
     3) las 4 fechas calculadas (cumpleaños, debut, debut selección, aniversario club actual) se ocultan si el Excel
        trae esa misma fecha (Abel pasa a 6/8; Nández debuts del Excel; Martirena ve los 2 debuts; Martirena y Martín
        Fernández mantienen cumple nuestro; Javi mantiene aniversario Colo-Colo; Aguirre todo lo nuestro) — en
        agenda_contenido Y agenda_anual (si no, vuelve a aparecer por Match Day);
     4) corregir fundación de Bragantino a 8/1; 5) sin tickets ni colores.
     Datos normalizados de la sesión: 114 fechas (scratchpad se pierde → releer `WebFirst/calendario first.xlsx`).
7. **Traspasos (cambio de club): ¿automáticos? + temporadas de pases.** La agencia pregunta si los
   traspasos de los jugadores Match Day son automáticos (y que cambie el club en todo), y cómo se
   controla a los de solo Contenido en cada ventana de pases (grande: ~julio–septiembre; chica:
   enero — investigar las fechas de las 6 ligas + Uruguay).
   - **Respuesta verificada 2026-09-30:** `sync-roster` corre **todos los lunes 04:00 UTC** y revisa
     a **los 11 jugadores activos** (Match Day Y Contenido) con `GET /transfers` de API-Football:
     si cambió de club, actualiza el club solo (y a los de Match Day les agrega un hito "traspaso");
     lo dudoso lo deja anotado para revisar, sin tocar el dato.
   - **PERO está caído desde el 22/09** (ver 🐞 abajo): la última corrida OK fue el 21/09.
   - Hueco a resolver: si un jugador de Match Day pasa a un club nuevo, `sync-partidos-sportmonks`
     no sabe el id de SportMonks de ese club (lista fija `CLUBES_SPORTMONKS`) → dejaría de traer sus
     partidos. Opciones: alerta automática "club sin id de SportMonks" + carga manual, o buscarlo solo.
   - **Hallazgo 2026-09-30 (corrida manual de sync-roster):** para **8 de 11** jugadores, el
     "último traspaso" de API-Football es viejo o no es el club actual (ej. Nacho: "Peñarol 2023" y hoy
     está en Bragantino; Aguirre: "América 2024" y está en Tigres). La guarda de 200 días evitó
     cambiarlos mal, pero significa que **la detección automática de traspasos casi no ve nada**: el
     /transfers de API-Football free está desactualizado para estos jugadores. Hace falta otra fuente
     (SportMonks para los de Match Day; ESPN/plantel del club para los demás) — ver propuesta.
   - Propuesta a charlar: en ventana de pases, un control extra (script/aviso) que compare el club
     de cada jugador contra 2 fuentes (API-Football + ESPN/SportMonks) y avise si difieren.
   - **Spike SportMonks (2026-09-30): SÍ tiene traspasos al día** (Nacho → Bragantino 01/01/2026,
     Aguirre → Tigres, Kevin → Genk) y el club actual de Abel (Peñarol), Maxi Silvera (Nacional) y
     Javi (Colo-Colo) aunque Uruguay no esté en el plan. → Propuesta: que sync-roster use SportMonks
     como fuente principal (API-Football de respaldo). Ventanas de pases (aprox., a confirmar):
     grande jun–sep, chica ene–feb según liga. Con SportMonks se puede revisar todas las semanas.

**🐞 URGENTE (hallado 2026-09-30): la clave de API-Football no funciona desde el 22/09.** Todas las
corridas de `api-football` (partidos de copas/selección, estadísticas de esos partidos y
`sync-roster`) fallan con "Missing application key"; la última OK fue el 21/09. `GET /status` con
la clave local da el mismo error → no es el secret de la Edge Function: la clave en sí dejó de
valer (¿cuenta vencida/borrada, clave regenerada?). SportMonks (5 ligas) sigue OK. Gerardo tiene
que revisar la cuenta en dashboard.api-football.com; si hay clave nueva: actualizar
`.secretos/.env` y el secret (`npm run secrets:edge -- API_FOOTBALL_KEY`), y re-correr las syncs.
**✅ RESUELTO 2026-09-30:** la clave guardada (dae1…b4) no era la de la cuenta activa (plan Free,
activa hasta 2027-04-04, 0 requests usados). Gerardo puso la clave correcta (f8fc…aa) en
`.secretos/.env` y en el secret. Claude disparó a mano `sync-partidos` (ok), `sync-estadisticas`
(ok, 1 registro) y `sync-roster` (ok, sin cambios). Queda pendiente el aviso automático (punto 8).

   - **✅ HECHO 2026-09-30 (rama `avisos-roster`):** `sync-roster` ahora usa SportMonks (contratos del
     jugador; respaldo: plantel del club) y SOLO avisa (opción 1 de Gerardo: no cambia datos).
     Migración 0029 (aplicada): códigos de SportMonks de Abel 1568, Franco Romero 260747, Martirena
     37420346, Silvera 261815, Peñarol 3338, Nacional 828. Deploy hecho por Gerardo; corrida
     manual: 11 revisados, 0 cambios, 0 errores. 7 tests unitarios + 5 de base (`npm run test:avisos`).
8. **Que la app no dependa de que alguien "renueve" claves + aviso automático si una fuente se cae.**
   - **✅ HECHO 2026-09-30 (misma rama):** cartel de avisos arriba de cada vista, solo para el
     Administrador (`avisos_sistema()`, 0029): fuente caída > 36 h (roster > 8 días), traspasos
     detectados y jugadores que ya no figuran en su club. El mail automático queda para después
     (necesita contratar un servicio de envío).
   La agencia no va a saber actualizar claves. Pedido: saber la vigencia de cada clave y
   automatizar lo posible.
   - Lo que se sabe: la clave de API-Football (plan free) no tiene fecha de vencimiento propia;
     deja de andar si la cuenta se borra/suspende o si se regenera la clave (confirmar en el
     dashboard qué pasó el 22/09). SportMonks: el trial terminaba **hoy 2026-09-30 22:21**; desde
     ahí cobra a la tarjeta de la agencia. **Confirmado por Gerardo (2026-09-30): la suscripción ya
     tiene la tarjeta de pago cargada.** (Igual el cartel de avisos del Administrador salta si
     `sportmonks/partidos` deja de estar en `ok`.)
   - Una clave no se puede renovar sola desde la app (la emite el proveedor). Lo automatizable:
     **detectar y avisar** — p.ej. un aviso visible para el Administrador ("La fuente de copas no
     responde desde el 22/09") y/o mail a Mazdesign cuando una sync falla 2 días seguidos.
9. **Partidos de la selección uruguaya en el calendario.** Incluir los partidos de Uruguay
   (Eliminatorias, Copa América, amistosos) con tiempo. Fuentes a investigar (spike): API-Football
   (ya trae selecciones; depende del punto 🐞), ESPN (`fifa.worldq.conmebol`, amistosos), web de la
   AUF. Definir: ¿en qué calendario (Match Day / general)? ¿generan ticket? ¿solo si convocan a un
   representado o siempre?
   - **Spike ESPN (2026-09-30): SÍ sirve.** Uruguay = equipo 212; ya figura "Uruguay vs India" el 6/10
     (amistoso). Las Eliminatorias CONMEBOL también están en ESPN (`fifa.worldq.conmebol`).
10. **Gerardo pasa 2 listas (pendiente de él):**
    - **Torneos** que juegan los equipos de las 5 ligas además del local (copas sudamericanas,
      Concachampions, copas nacionales, etc.).
    - **Estadios** de todos los equipos (respaldo para cuando SportMonks no trae o trae mal la sede).
    - **✅ Recibidas (2026-09-30):** `WebFirst/Estadios.xlsx` (hoja por liga: Liga MX, Brasileirão, Jupiler, Chile,
      Saudi) + `WebFirst/Estadios uruguay.xlsx` (16 equipos, incluye Central Español y MCT) + `WebFirst/Torneos ligas.xlsx`.
    - **Estadios — decidido (Gerardo): opción a.** Se muestra el nombre del Excel cuando el partido es en la cancha
      HABITUAL del local; si la fuente trae otra (neutral, mudanza) se respeta la fuente. Nota de Gerardo: los chicos
      de Uruguay a veces reciben a Peñarol en el Centenario (se avisa con tiempo, no siempre) → la fuente manda ahí.
      Hoy los 86 próximos de Match Day tienen estadio, pero en inglés/otro nombre ("Mexico City Stadium" = Estadio
      Banorte (Azteca), "Guadalajara Stadium" = Akron, ciudades en inglés). Nombres de equipo ≠ fuentes → tabla de alias.
    - **Torneos — spike ESPN (2026-09-30, solo lectura):** ESPN tiene casi todos (mex.campeon, concacaf.champions,
      concacaf.leagues.cup, campeones.cup, fifa.cwc, fifa.intercontinental_cup, bra.copa_do_brazil,
      bra.supercopa_do_brazil, bra.camp.paulista, conmebol.libertadores/sudamericana/recopa, chi.copa_chi,
      chi.super_cup, uefa.champions/europa/europa.conf, ksa.kings.cup, afc.champions, afc.cup). NO tiene: Copa de
      Bélgica, Supercopa de Bélgica, Supercopa saudí, Liga de Campeones del Golfo, Campeonato Árabe (siguen con
      API-Football, ventana de ~3 días).
      **Hallazgo:** faltan HOY partidos de Match Day en la web: Colo-Colo–Puerto Montt (Copa Chile, 6/10) y
      Al-Qadisiyah en AFC Champions League Elite (7 partidos desde el 12/10) + Copa del Rey (1/12). Causa: las copas
      vienen de API-Football gratis (ventana ~3 días) → aparecen tarde y el ticket nace vencido.
    - **✅ Parte 1 (copas desde ESPN) EN PRODUCCIÓN (2026-09-30):** migración 0033 aplicada (10 competencias +
      prioridad sportmonks → espn → api-football en proximos_partidos), `sync-espn-uruguay` deployada (50 torneos,
      copas de Match Day primero, tope 120 s; corrida en prod 48 s, ok, 17 partidos). QA en prod: Colo-Colo–Puerto
      Montt (Copa Chile, 6/10) con ticket de Javi que vence el 4/10; Al-Qadisiyah–Pakhtakor (AFC Elite, 12/10) con
      ticket de Nahitan que vence el 10/10. Spec/plan: planeacion/specs|plans/2026-09-30-copas-espn*.
      Pendientes chicos: tarjetas de copa sin ronda y rivales ESPN sin escudo; texto del aviso "partidos de
      Uruguay (ESPN)" ahora cubre también copas; distinto día ESPN vs API-Football → dos tarjetas (raro).
    - **Parte 2 (estadios) en curso.** Cruce Excel ↔ fuentes: la mayoría son renombres (Mexico City Stadium =
      Azteca, EGO Stadium = Prince Mohamed bin Fahd…); donde la fuente dice OTRA cancha se respeta la fuente
      (opción a): Atlante/Cruz Azul en el Azteca (Excel: Ciudad de los Deportes), Huachipato, Deportes Limache,
      Al Ahli, MCT en el Centenario. Alias de equipos a mano (Juventud ≠ Juventude, Nacional ≠ Internacional).
    - **✅ Parte 2 (estadios) EN PRODUCCIÓN (2026-09-30):** migraciones 0034 + 0035 aplicadas. Tabla
      `estadios_equipo` (102 equipos; datos en `supabase/datos/estadios-agencia.json` = Excel + equivalencias
      revisadas a mano) + trigger en `partidos` (todas las syncs): regla 1 = cancha habitual del local → nombre y
      ciudad de la agencia (sin estadio: respaldo SOLO en liga, 0035); regla 2 = otra cancha que es la habitual de
      OTRO equipo y no ambigua → nombre de la agencia (Atlante en el Azteca → "Estadio Azteca"). 47 de 95
      próximos de Match Day cambiaron, 0 sin estadio. QA dev: tarjetas, panel y Copiar con los nombres nuevos.
      Nombres literales del Excel ("Nabi Abi Chedid" sin "Estádio"). Falta Al-Qadisiyah en el Excel.
      **Para editar:** cambiar el JSON/Excel → nueva migración con los updates a `estadios_equipo` y después
      `update partidos set estadio = estadio;` (re-toca los partidos ya cargados).
      Pendientes chicos: nombres genéricos en la regla 2 ("Estadio Parque Artigas" también es de Paysandú); alias
      de API-Football para copas ("Club America", "Sao Paulo"…); estadio "" no se trata como vacío.

### 🎫 Tickets de diseño — ✅ EN PRODUCCIÓN (2026-09-29, Sesión 13)

**Estado:** las 11 tareas del plan hechas con subagentes (implementador + revisor por tarea +
revisión final de toda la rama con el modelo más capaz → "listo tras arreglos" → tanda F1–F8
aplicada y re-revisada). `npm test` 158/158, `test:seguridad` 23/23, `test:tickets` 33/33,
lint + tsc OK. QA del ciclo completo con los 4 usuarios contra el dev de Gerardo: OK.

**Salida a producción (hecha):**
1. Rama `tickets-diseno` integrada a main (fast-forward) y borrada; tests + lint OK sobre main.
2. `git push` (Gerardo) → deploy Vercel. QA en prod: Felipe creó un ticket "QA —" (Genk vs
   Mechelen) y lo canceló → `pendiente` → `cancelado`, historial `creado, cancelado`, 0 errores.
3. Limpieza: Gerardo corrió el SQL de limpieza (plan Task 4 Step 6) en el SQL Editor; Claude
   verificó `tickets` = 0 y `tickets_historial` = 0. La base queda limpia para la entrega.
   `scripts/limpiar-tickets.sql` NO está en el repo (el auto-mode no dejó a Claude escribirlo);
   el SQL está en el plan si hace falta de nuevo.

**Hallazgos importantes corregidos durante la implementación** (detalle en los commits):
`perfiles_publicos` escribible por cualquier logueado → `revoke all`; `ticket__mover` fallaba
abierto con parámetro desconocido; limpieza a prueba de fallos en el test de concurrencia;
`mensajeError` mostraba errores técnicos en inglés; contraste AA y foco con teclado (panel,
formulario, navegación entre paneles); consulta de tickets sin límite → filtrada por estado /
ventana; sin vuelta del ticket al partido → botón "Ver partido".

**Decisiones tomadas por Claude (revisables):** rama en la misma carpeta (no worktree) para el QA
contra el dev; tests `*.test.ts` sin cabecera (convención del repo); `mensajeError` solo muestra
tal cual mensajes con código P0001/42501; si falla la lectura de tickets en el panel del partido
se oculta "Crear" (evita duplicados); tickets pendientes de un partido borrado aparecen en el
contador del Admin y del CM que los creó.

**✅ Decisiones de Gerardo sobre los pedidos de tickets (2026-09-29, "todo como recomendás"):**
1. Lucecita: a cada uno lo que le toca (`pendientesDe`): Diseñador → "Ticket pendiente"
   (pendientes/devueltos); Admin/CM → "Para revisar" (en revisión: Admin todos, CM los suyos).
   Resto: solo el chip, sin parpadeo. Parpadea ~5 s al entrar y queda roja fija (WCAG 2.2.2);
   sin animación con `prefers-reduced-motion`.
2. Calendario general: al chip actual se le suma el texto corto + la misma lucecita.
3. Pantalla "Tickets": Admin todos, CM los que creó, Diseñador todos, Prueba no la ve.
   Abre con los abiertos (del más nuevo al más viejo) + filtro para ver publicados/cancelados.
   Se llama "Tickets". En celular: barra inferior o hamburguesa (se decide al diseñarla).
4. Ticket desde la ficha del jugador: quien crea elige la fecha del evento (cumpleaños viene
   precargado); límite = 2 días antes; chip en el día del evento; más de uno por jugador OK.
5. Filtros: "Match Day" = partidos de jugadores Match Day; "Contenido" = partidos + fechas de
   los jugadores de Contenido.
Orden: lucecita + calendario → filtros → pantalla Tickets → tickets desde ficha (migración).
- **✅ 1 y 2 HECHOS (2026-09-29, falta push):** `debeActuar` (permisos) + `TEXTO_ALERTA` /
  `alertasPorPartido` (estados) con tests; `pendientesDeSesion` (React.cache, una sola lectura
  por request para barra + páginas); `AlertaTicket` en tarjeta de /partidos, panel del partido
  y chip de /calendario (Match Day). Tarjeta tentativa con alerta no se atenúa. QA con los 4
  usuarios en dev :3100: Maxi "Ticket pendiente", Felipe "Para revisar" tras la entrega,
  Pedro/Alexis nada; animación 1 s × 5; 390 px sin scroll. Ticket de QA 8b6c198c cancelado.
  Nota: el "Calendario general" no muestra tickets porque hoy todo ticket es de un partido
  (van en Match Day); aparecerán ahí con los tickets desde la ficha (punto 4).
- **✅ 5 HECHO (2026-09-29, falta push):** filtros "Match Day" (partidos, sin fechas) y
  "Contenido" (fechas + partidos de jugadores solo-Contenido). Vista nueva
  `proximos_partidos_contenido` (0027, aplicada por Gerardo; `proximos_partidos` no cambia).
  Tarjetas de Contenido sin panel, sin Dropbox, sin tickets y sin flecha. QA :3100: Todos 86+23,
  Match Day 86, Contenido 7 (Aguirre) + 23; 390 px sin scroll.
  Dato raro de SportMonks: la sede "Estadio Universitario" (id 343651, capacidad 700) figura
  en Mexico City, y SportMonks la asigna a partidos de Tigres (su estadio es el Universitario
  de Nuevo León, San Nicolás). Es dato de la fuente, no un bug nuestro; si molesta, se puede
  corregir a mano la sede de esos partidos.
  **Decisión de Gerardo (2026-09-29):** se deja para más adelante; Gerardo arma una lista de
  estadios de las 5 ligas como respaldo para cuando SportMonks no tenga (o tenga mal) la sede.
- **Decisión de Gerardo (2026-09-29):** en celular, barra de pestañas inferior (no hamburguesa)
  cuando se sume "Tickets" a la navegación.

**📝 Pedido de Gerardo (2026-09-29, mientras revisa en prod):**
- En cada **tarjeta de partido** de /partidos (ej. "RB Bragantino vs Atlético Mineiro · Estadio… ·
  Fotografías · Match Day") mostrar una alerta **"Ticket pendiente"** con una **lucecita roja que
  parpadea**, para que Maxi la vea aunque no mire el globito de la barra superior.
- En el **detalle del partido** (panel) ya se ve el ticket, pero que el pendiente también **parpadee**.
- A definir al implementar (Regla 0): qué estados cuentan como "pendiente" para cada cargo
  (¿solo `pendiente`/devuelto para Maxi, y `en_revision` para Admin/CM?). Accesibilidad WCAG
  2.2: parpadeo suave (pulso, < 3 destellos por segundo), apagado con `prefers-reduced-motion`,
  y el texto "Ticket pendiente" siempre visible (el color/movimiento no es la única señal).

**📝 Pedido de Gerardo (2026-09-29) — investigar cuando termine de revisar:**
- Partido **RB Bragantino vs Atlético Mineiro**: muestra el estadio ("Arena MRV") pero **no la
  ciudad** ni el resto de los datos de la sede. Averiguar si SportMonks no la manda para ese
  estadio, si la sync no la guarda, o si la tarjeta no la muestra (revisar los otros partidos
  de Bragantino y la ficha del venue en la base).
- **Uruguayos de Contenido sin estadísticas (PENDIENTE, decisión de Gerardo 2026-09-29):** Abel
  Hernández, Franco Romero (Peñarol), Gastón Martirena, Maxi Silvera (Nacional) tienen 0
  estadísticas: la liga uruguaya no está en el plan Starter de SportMonks y API-Football free
  no da la temporada actual. Opciones a futuro: ESPN (tiene `uru.1`) o carga manual.
  Preguntar a la agencia si a Contenido le importan las estadísticas o solo las fechas.
- **✅ Ciudad de la sede (Arena MRV / Estadio Universitario):** SportMonks manda `city_name`
  null en esas sedes; ahora se pide `venue.city` y se usa de respaldo (commit 96a279d).
  Desplegado y verificado en prod (Arena MRV → Belo Horizonte).
- **✅ HECHO (2026-09-29) Rodrigo Aguirre + doble conteo de totales — 0026:**
  causa: la sync de SportMonks tomaba solo jugadores Match Day y Tigres/Aguirre no tenían id
  de SportMonks (Tigres 609, Aguirre 129658). La sync ahora toma también Contenido y a
  Tigres. Al investigar apareció un bug previo: `totales_jugador` sumaba stats anteriores a
  `base_actualizada_en` (Nández 422→389 partidos, 36→28 goles; Pereira 263→229; Sosa
  168→153…) → hitos inflados. 0026 corrige la vista y carga los 2 ids; probada en
  transacción con ROLLBACK contra prod (totales exactos). Pasos: (1) Gerardo aplica 0026
  (SQL Editor), (2) Gerardo `npm run deploy:funcion -- sync-partidos-sportmonks`,
  (3) `node scripts/backfill-historico-sportmonks.mjs 2279` (solo Tigres) y verificar la
  temporada de Aguirre. → Hecho: 0026 aplicada, función desplegada, backfill Tigres (54
  fixtures) y Bragantino; ficha de Aguirre en prod: Apertura 2026 8 PJ, 675 min, 3 G, 1 A;
  carrera 426 (sin cambio, correcto); Arena MRV → Belo Horizonte. Nota: la vista da permisos de escritura a anon/authenticated desde
  0003 (inofensivo: vista agregada, no actualizable) — revisar en una limpieza de grants.
- **Rodrigo Aguirre — temporada 2026 vacía (reporte original):** la ficha dice "la temporada recién arranca /
  0 partidos registrados este año", pero la Liga MX ya va por la jornada 10–11 y **tenemos
  acceso a esa liga** en SportMonks. Averiguar por qué no entran sus estadísticas (¿id de
  temporada, id del jugador, la sync de stats no corre para Liga MX, o el filtro de "este año"?).

**📝 Pedido de Gerardo (2026-09-29) — tickets desde la ficha del jugador:**
- Botón **"Crear ticket de diseño"** también en la **ficha del jugador**, para pedidos que no
  son de un partido (ej. diseño por el cumpleaños de Rodrigo Aguirre). Lo crean Admin y CM.
- A definir (Regla 0): hoy `ticket_crear` exige un partido y la fecha límite sale de la fecha
  del partido → hace falta migración (0026): ticket sin partido, con **fecha del evento**
  (cumpleaños/aniversario/fecha manual) para calcular la fecha límite; cómo se ve en el
  calendario (¿chip en el día del cumpleaños?) y en el globito de pendientes.

**📝 Pedido de Gerardo (2026-09-29) — alerta de ticket en el calendario general:**
- En /calendario, si un partido tiene un ticket abierto, que se vea una **alerta explícita**
  ("Ticket abierto"). Ojo: hoy ya hay un chip de color por estado (Task 9) — confirmar con
  Gerardo si no lo vio (con la base limpia no había tickets) o si quiere algo más visible
  (texto + mismo parpadeo que en las tarjetas de /partidos).

**📝 Pedido de Gerardo (2026-09-29) — pantalla "Tickets" (historial):**
- Nueva opción en la **barra de navegación** ("Tickets" / "Historial de tickets") que abra una
  pantalla con la **lista de tickets del más nuevo al más viejo**, con el estilo del detalle de
  partido. Objetivo: que Pedro (y Felipe/Maxi) vean de un vistazo qué está pendiente, **por
  vencer** y **vencido**, y actúen ahí mismo (clic → panel del ticket).
- A definir: qué ve cada cargo (¿todos los tickets o solo los suyos?), filtros por estado,
  incluir cancelados/publicados o solo abiertos por defecto, paginación (la consulta debe ir
  acotada — ver hallazgo "consulta sin límite" de la revisión).

**📝 Pedido de Gerardo (2026-09-29) — dos filtros más en /partidos:**
- Hoy: Todos · Hoy · Esta semana · Internacional · Con hito · Fechas. Agregar:
  - **Match Day** → solo los partidos de jugadores con cobertura Match Day.
  - **Contenido** → solo lo de los jugadores de Contenido.
- A definir: si "Contenido" muestra los partidos de esos jugadores, sus fechas (cumpleaños/
  aniversarios) o ambos; verificar en la base cómo está marcado cada jugador (Match Day vs
  Contenido) antes de filtrar.

**🐞 Bug reportado por Gerardo (2026-09-29) — ✅ ARREGLADO (falta push + probar en el iPhone):**
- Causa real (no era el globito): (1) la nav de 4 opciones quedaba apretada en ~40 px al lado
  de la marca, con scroll lateral escondido ("Parti…"); (2) el panel lateral cerrado (fijo,
  corrido a la derecha) puede ensanchar la página en Safari iOS. Arreglo solo en `app.css`:
  en ≤ 620 px la nav pasa a una 2.ª fila a todo el ancho (texto más chico en ≤ 370 px);
  `html { overflow-x: clip }`; panel cerrado con `visibility: hidden`. Verificado inyectando
  el CSS en prod: 390/375/360 px sin scroll y nav completa; tablet y desktop sin cambios.
  Ojo: si se agrega "Tickets" a la nav (pedido de más abajo) no entra una 5.ª opción en
  celular → habrá que resolverlo en ese diseño (ícono, o menú).
  **Decisión de Gerardo (2026-09-29):** por ahora quedan las pestañas visibles en 2.ª fila; al
  hacer la pantalla "Tickets" se elige entre menú hamburguesa y barra de pestañas inferior
  (Claude recomienda la barra inferior: secciones a la vista y al alcance del pulgar).
- Reporte original:
- En el iPhone 14 (390 px de ancho) la web es más ancha que la pantalla: hay **scroll a los
  costados** y la **barra de navegación se corta** (se oculta la "F" del avatar de Felipe o el
  logo de Football First).
- Sospecha: el **globito de tickets** (`ContadorTickets`) sumado a la barra superior en esta
  entrega la ensanchó. El QA de Task 11 midió 390 px sin scroll con Alexis (que no tiene
  globito) — no con Felipe/Pedro/Maxi. Reproducir a 390 px con cada usuario y en Safari iOS
  (barra de direcciones, `100vw` vs ancho real) antes de arreglar.

**Candidatos para una migración `0026` (menores, no bloquean):** `search_path = public, pg_temp`
en las funciones security definer; límite de largo del link; `ticket_dias_anticipacion()` stable
en vez de immutable; separar el update de `inicio_utc_conocido` del aviso (hoy si falla el texto
se pierden ambos); no tocar `actualizado_en` de publicados/cancelados al reprogramar.
**Menores de UI que pueden seguir:** señal de "tentativo" en chips con ticket, hover de chips con
ticket, especificidad `.drop>button` vs `.tkc__i`, "· N" leído como "N tickets", error del form
de crear sin `aria-describedby`, sesión vencida → 404 en vez de 401.

**⏳ A confirmar con la agencia:** días de anticipación (hoy 2); ¿un ticket por partido o más?;
partido cancelado en la fuente llega como `sin_datos` → hoy NO genera aviso en el ticket.

### 🎫 Tickets de diseño (Admin/CM → Diseñador) — SPEC APROBADA (`planeacion/specs/2026-09-28-tickets-diseno.md`)

Nueva funcionalidad pedida por la agencia (vía Gerardo). Tratada como **arquitectónica**:
preguntas → enfoques → diseño → spec escrita (revisa Gerardo) → plan → código. **No codeado.**

**Decidido con Gerardo:**
- Crean tickets el **Administrador** y el **Community Manager**; los recibe el **Diseñador**.
- El ticket va **atado a un partido** (calendario de **Match Day**), y el partido a su día. Se
  pinta **el chip del partido** (no la celda entera); clic → tarjeta grande con borde del color.
  Partido sin ticket = no se hace nada, se ve como hoy.
- Estados: 🔴 **Pendiente** (nuevo o devuelto con correcciones) → 🟡 **En revisión** (el
  Diseñador lo terminó) → 🟢 **Aprobado** (el Diseñador lo publica). Si hay correcciones: vuelve a
  🔴 y el ciclo se repite. **Revisa quien lo mandó** (la "pelotita" va entre esa persona y el
  Diseñador).
- **Fecha límite = 2 días antes del partido**, como valor configurable (mínimo 1).
- **Historial tipo sistema de tickets:** conversación completa con fecha/hora/autor, cambios de
  estado incluidos. **Solo se agrega, nunca se edita ni borra** (respaldo ante problemas de
  entregas) — lo hace cumplir la base, no solo la pantalla.
- **Mensajes automáticos del sistema** en la conversación cuando el partido se reprograma o se
  cancela (trigger en la base sobre `partidos`, sirve para cualquier fuente de sync). Si se
  reprograma, la fecha límite se mueve con el partido.
- El diseño en sí **sigue por Dropbox**; esto es solo seguimiento.
- Un ticket por partido (lo normal), pero la estructura admite más de uno por si hace falta.
- **4º estado ✅ Publicado** (el Diseñador lo marca después de 🟢; queda fecha/hora de cada paso).
- **Permisos (opción a):** los 3 ven todo y escriben en la conversación; crean Admin y CM;
  el Diseñador marca 🟡 y ✅; aprueba/devuelve **quien lo creó**, y el **Admin cualquiera**
  (respaldo si el CM no está). El historial registra quién hizo cada paso.
- Base existente a evaluar: tablas vacías de Fase 2 (`piezas`, `piezas_aprobaciones`,
  `piezas_comentarios`, `piezas_versiones`, `campanas`).

**⏳ A confirmar con la agencia (tickets):**
- [ ] Días de anticipación de la fecha límite (hoy: 2; mínimo 1).
- [ ] ¿Siempre un solo ticket/diseño por partido, o a veces más (previa, resultado, stats)?

### 📁 Botones Dropbox también en partidos — ✅ HECHO y en producción (deploy `674ca0f`, QA en prod OK, 2026-09-28)

Pedido del Diseñador: tener "Fotografías / Match Day" a mano sin ir hasta Jugadores. Ver
detalle en §4 Sesión 12.

### 🗓️ Página Partidos: eventos de Contenido — ✅ HECHO y en producción (deploy `ddd33c1`, QA en prod OK, 2026-09-28)

Detalle en §4 Sesión 12. **⚠️ Hallazgo: la migración `0022` (años en el título del aniversario
de club) NO está aplicada en prod** — `agenda_anual` y `agenda_contenido` siguen con
"Aniversario de CA Peñarol" sin "(135 años)", aunque el `.sql` está commiteado desde `38e89f3`
(junto con `0023`, que sí se aplicó). Gerardo aprobó aplicarla; el auto-mode bloqueó a Claude →
**la corre Gerardo:** `npm run migracion supabase/migrations/0022_aniversario_club_anios.sql`.

### 🔑 Recuperar contraseña — EN ESPERA de Gerardo (anotado 2026-09-28, Sesión 12)

Hoy no hay "olvidé mi contraseña": los mails internos (`@footballfirst.uy`) no existen, así que
el reset lo hace un admin (`npm run seed:usuarios -- --reset-clave`, resetea los 4).
**Gerardo está averiguando qué correo usa la agencia** (si tiene) y, si no, qué hosting/plan
van a usar para publicar la webapp, para sacar el correo de ahí. Con eso se decide:

- **Mails de prueba mientras tanto:** alias de Gmail de Gerardo (`gerardoagustin+felipe@gmail.com`,
  `+pedro`, `+maxi`, `+alexis` — Supabase exige un mail distinto por cuenta; todos llegan a su
  bandeja). Al entregar, un script `cambiar-mails` pone el mail real de cada uno (claves intactas).
- **SMTP propio obligatorio:** el de Supabase gratis manda ~2 mails/h y solo a miembros del
  equipo del proyecto. Opciones: SMTP del hosting/correo de la agencia (lo que averigua Gerardo),
  Gmail SMTP con contraseña de aplicación (rápido, sin dominio) o Resend (gratis, requiere DNS
  del dominio). La credencial SMTP la pega Gerardo en Supabase (Authentication → Emails → SMTP),
  nunca pasa por Claude ni por el repo.
- **Login pasaría a mail + contraseña** (recomendado; mantener el login por nombre obliga a una
  búsqueda nombre→mail server-side y abre enumeración de usuarios). Pendiente de confirmar.
- **Qué se construiría:** link "¿Olvidaste tu contraseña?" en `/login` (respuesta siempre igual,
  exista o no el mail) → mail con link de 1 h → ruta pública `/auth/confirm` (`verifyOtp`,
  tipo `recovery`) → página para elegir clave nueva → adentro. Configurar Site URL + Redirect URLs
  en Supabase. Sumar a `test:seguridad`: link de un solo uso, misma respuesta con mail inexistente,
  rutas nuevas sin datos sin sesión.
- **Alternativa sin mail** (si no hay correo): texto en el login "Pedile a Felipe que te la
  restablezca" + reset de UN usuario (`--reset-clave pedro`), o reset desde la web por el
  Administrador (se cruza con los cambios de roles del documento de la agencia).

### ⚠️ ALCANCE DE FASE 1 — EN CONGELAMIENTO (acordado 2026-09-10, Sesión 7)

Gerardo habló con la agencia y su socio: **no se codea ninguna funcionalidad nueva hasta
tener la lista DEFINITIVA de Fase 1.** El motivo es evitar el "cuento de nunca acabar" —
pedidos sueltos que se van acumulando y terminan alterando la BD / la arquitectura de forma
reactiva. La agencia debe entregar: "esto es todo Fase 1, hasta acá y no más".

**Cuando llegue esa lista, antes de tocar código:**
1. **Paso de arquitectura.** Clasificar cada ítem: puro frontend / necesita columna-tabla-vista
   nueva / roza cosas en producción (`agenda_anual`, `partidos`, RLS, motor de hitos). Los que
   tocan la BD se diseñan **juntos** en 1-2 migraciones pensadas, no una por pedido.
2. **Congelar por escrito** en `planeacion/alcance-funcionalidades.md`: la lista final de Fase 1
   + explícito qué queda AFUERA / para Fase 2. Ese doc pasa a ser el límite: lo que no está
   ahí, no entra.
3. **Lista de "dejado preparado para el CRM/ERM"** (Fase 2): qué estructura ya está puesta
   (las tablas CRM de `0001` existen solo como esquema), qué decisiones quedan para el arranque.

Los pendientes de abajo (bug `0015`, enum aplazado/cancelado, franja de densidad,
reconciliación Transfermarkt, FBref, etc.) quedan en espera: cada uno se marcará "entra a
Fase 1" o "Fase 2 / descartado" según la lista de la agencia.

---

### Cuenta de SportMonks en trial hasta 2026-09-30 — resuelto/esperado (2026-09-20)

Consultando la API en vivo para otra cosa (ver más abajo), la respuesta de
`GET /fixtures/{id}` trajo este bloque de `subscription`:

```json
"plans": [{ "plan": "Starter - Trialing until 2026-09-30 22:21:15", "sport": "Football", "category": "Advanced" }]
```

**Aclarado por Gerardo:** el contrato es directo entre la agencia y SportMonks (no de
Mazdesign) — aprovecharon los 14 días de trial y al vencerse el cobro se aplica solo a la
tarjeta de la agencia. Ya está confirmado de su lado, sin acción pendiente para nosotros. Se
deja igual la fecha (2026-09-30) anotada acá por si conviene confirmar informalmente con la
agencia que el cobro se efectivizó, ya que el sync de Match Day en producción depende de esa
cuenta.

---

### Sidelined (lesiones/suspensiones con anticipación) — candidato para cuando llegue la lista de Fase 1 (2026-09-20)

Pregunta de Gerardo: cómo mostrarle a la agencia si un jugador está convocado, lesionado o
suspendido para el próximo partido, para decidir si conviene armar el contenido de Match Day.
Verificado en vivo contra la API real (no solo documentación), sin tocar código de producción:

- **La convocatoria real** (`include=lineups.player`, ya usada por `sync-partidos-sportmonks`)
  solo se confirma **~1h antes del partido** — sirve para saber el 11 titular, no para
  planificar contenido con días de anticipación.
- **`Sidelined` (lesiones + suspensiones) SÍ está incluido en el plan Starter, sin costo
  extra.** Particularidad: no es un include de jugador/plantilla (`/players/{id}?include=
  sidelined` da 404, "does not exist on Player") — es un include del **fixture**:
  `GET /fixtures/{id}?include=sidelined.player;sidelined.type`. Probado contra los 6 clubes
  reales de la cartera (2026-09-20): aparecieron casos concretos con 1-3 semanas de
  anticipación (ej. Bragantino vs Atlético Mineiro, 2026-10-03: 9 jugadores marcados, mezcla
  de lesiones — `Hamstring Injury`, `Cruciate Ligament Tear`, `Knee Injury` — y suspensiones —
  `Yellow Card Suspension`, `Red Card Suspension`). Colo-Colo dio vacío en su ventana (no
  tiene casos activos hoy, no es una limitación del plan). Cada registro trae `player`
  (id, nombre, foto) y `type` (tipo específico de lesión/suspensión); falta probar el include
  anidado `sidelined.sideline` para fecha de inicio/fin de la baja.
- **No implementado.** Es funcionalidad nueva y "lesiones con detalle" está explícitamente
  listado como fuera de alcance de Fase 1 (`alcance-funcionalidades.md` §5). Además el
  proyecto está en congelamiento de alcance (ver arriba). Queda anotado acá como técnicamente
  viable y verificado, para retomar recién cuando la agencia mande la lista definitiva de
  Fase 1 (evaluar ahí si entra a Fase 1 o Fase 2).

---

### Auditorías de cierre (agregado 2026-09-16, Sesión 9) — pendiente

Gerardo pidió dejarlas anotadas para hacerlas al cierre del proyecto, antes de pasar a la
siguiente etapa. Confirmado con Gerardo que son sobre **Football First** (no sobre otro
proyecto), pese a que hoy la doc dice "app interna sin SEO" (ver línea ~621) — parte de la
auditoría de SEO es justamente confirmar si eso sigue siendo así o si hay páginas públicas
(login, landing) que sí necesitan SEO real.

- [ ] **Auditoría de seguridad completa** de toda la web: RLS de Supabase en todas las tablas,
      manejo de auth/sesión, validación de inputs, exposición de secrets/env, cabeceras HTTP,
      dependencias con vulnerabilidades conocidas, Edge Functions (auth entre ellas y
      `SYNC_FUNCTIONS_SECRET`), etc. — **baja, al cierre del proyecto**
- [ ] **Revisión de código con agentes** (multi-agente) de todo lo hecho — decidido por Gerardo 2026-10-01:
      se hace acá y no por cambio, para cuidar el límite semanal. — **al cierre del proyecto**
- [ ] **Auditoría de SEO completa** — Gerardo cree que puede que ya esté resuelta; confirmar
      antes de darla por cerrada (meta tags, sitemap, robots.txt, rendering de páginas públicas
      si las hay). — **baja, al cierre del proyecto**

---

### Sesión 8 — roster definitivo + fix de sync (2026-09-16)

- [x] ~~Desplegar `sync-partidos`, `sync-fixtures-espn`, `sync-roster`~~ — hecho 2026-09-16.
      Gerardo corrió `npm run deploy:funcion -- <nombre>` a mano (el deploy directo lo bloquea
      el permiso de auto-mode de Claude Code) desde `WebFirst/` (el error `ENOENT` inicial era
      por correrlo un nivel arriba, en `FirstUY/`). Commit `abb9f98` pusheado a `main`.
- [ ] **`scripts/importar-datos-manuales.ts`** (lee el `.xlsx` directo en vez de transcribir a
      mano) — **decidido 2026-09-16: se construye recién cuando la agencia mande el paquete
      completo** (todas las fechas + fotos + el resto de la info pendiente), de una sola vez,
      no por partes. Hasta entonces se sigue con el patrón actual (Gerardo pasa los datos,
      Claude actualiza el script/seed a mano). — baja, en espera de la agencia

### Sesión 9 — migración a SportMonks (2026-09-16)

La agencia decidió **pagar SportMonks** (plan Starter, 29€/mes, 5 ligas) para reemplazar a
ESPN/API-Football en las 5 ligas domésticas de los 6 representados de Match Day (Arabia, Liga
MX, Brasileirão, Chile, Bélgica; Liga MX cubre a Toluca Y Atlante con 1 sola liga).
Copas/continentales (Libertadores, Leagues Cup, Concachampions, etc.) quedan **fuera** del plan
Starter → siguen con API-Football como hoy. Ningún plan de SportMonks da fecha de debut
profesional/selección — esos 2 campos siguen 100% manuales por Excel (aceptado por Gerardo).

**Pruebas de solo lectura (API key recibida 2026-09-16, `scripts/consultar-sportmonks.mjs`):**
- Los 6 representados salen completos en `/squads/teams/{id}` (posición, dorsal, nacimiento).
- **Convocatoria real confirmada**: `/fixtures/{id}?include=lineups.player` distingue titular
  (`type_id 11`) de suplente (`type_id 12`); probado contra 6 partidos reales de Atlante — el
  jugador aparece/falta de forma consistente con ausencias reales, no con huecos del proveedor.
  Esto cierra el gap que ni API-Football free ni ESPN pudieron cerrar nunca.
- Nombres de equipo en SportMonks ≠ API-Football/ESPN (`Al-Qadsiah`, no `Al-Qadisiyah`;
  `Bragantino`, no `RB Bragantino`) — hubo que re-resolver los 6 team-id por `/teams/search`.

**Implementado (código listo, build+lint+104 tests OK):**
- `_shared/sportmonks.ts` (cliente fetch, pagina `/fixtures/between/{desde}/{hasta}/{teamId}`
  hasta agotar `pagination.next_page` — el plan ignora `per_page>25`) + `_shared/sportmonks-
  partido.ts` (lógica pura: `normalizarFixture`, `mapearEstadoSportmonks` — mapeo completo de
  `GET /states`, verificado en vivo —, `convocadoEnLineups`) + `sportmonks-partido.test.ts`
  (10 tests, fixtures reales recortados del derby Atlante-Toluca).
- **`supabase/functions/sync-partidos-sportmonks/`** (función nueva): un solo
  `include=lineups.player;participants;state;venue` por club trae equipos+estado+sede+
  convocatoria de toda la temporada en 1-2 llamadas (a diferencia de ESPN, que hacía una
  llamada por evento). Escribe `partidos_jugadores.convocado` directo (a diferencia de
  `sync-partidos`/`sync-fixtures-espn`, que lo dejan `null` para que `sync-estadisticas` lo
  resuelva después) — se actualiza en corridas sucesivas a medida que SportMonks lo publica
  (~1h antes), nunca se vuelve a `null` un valor ya conocido. **Smoke-test end-to-end contra la
  API real** (no Supabase) con el código tal cual quedó: 36 fixtures de Toluca en 2026, 27 con
  alineación ya publicada, `convocado` de Pereira correcto en las 8 revisadas.
- **`sync-partidos`** (API-Football) ajustado: `LIGAS_DOMESTICAS_SPORTMONKS` (ids 262/144/71/
  265/307) descarta esas 5 ligas del filtro de fixtures relevantes — sigue trayendo copas/
  continentales de los mismos 6 clubes, ya no duplica las domésticas que ahora trae SportMonks.
- **Migración `0015` (APLICADA)**: columnas `clubes.id_externo_sportmonks` /
  `jugadores.id_externo_sportmonks` (aparte del par `proveedor_externo`/`id_externo` existente,
  que sigue en api-football porque esos mismos 6 clubes/jugadores TAMBIÉN se sincronizan por
  API-Football para copas) + backfill de los 6 pares de cada uno. `npm run tipos:db` corrido.
- **Migración `0016` (escrita, NO aplicada a propósito)**: apaga el cron de
  `sync-fixtures-espn` y agenda el de `sync-partidos-sportmonks` (mismo horario, 03:30 UTC).
  Deliberadamente separada de `0015` para no dejar una ventana sin cobertura de temporada
  completa si se aplicara antes de desplegar/probar la función nueva.

**✅ DESPLEGADO Y VERIFICADO EN PRODUCCIÓN (2026-09-16, mismo día):**
1. Gerardo desplegó `sync-partidos-sportmonks` y redeployó `sync-partidos`.
2. Primer intento falló: `SPORTMONKS_APIKEY` estaba solo en `.secretos/.env` (local), nunca
   como secret de Edge Functions en Supabase — a diferencia de `API_FOOTBALL_KEY`, que sí se
   había subido en su momento. Se armó `scripts/configurar-secret-edge.mjs` (`npm run
   secrets:edge -- SPORTMONKS_APIKEY`, mismo patrón que `deploy:funcion`) porque
   `supabase secrets set` directo lo bloquea el auto-mode ("Secret-Store Writes"), igual que
   el deploy. Gerardo lo corrió y quedó resuelto.
3. Corrida manual de `sync-partidos-sportmonks`: `estado:'ok'`, **188 registros afectados**,
   **0 clubes con error**, 94 partidos (temporada completa de los 6 clubes). Verificado en
   `partidos_jugadores`: partidos futuros lejanos → `convocado: null` (sin publicar aún,
   correcto); partidos ya jugados → `true`/`false` reales (Méndez con `false` en un finalizado
   — ausencia real). **Cero partidos pasados con `convocado` sin resolver.** Sin clubes
   duplicados (Toluca sigue siendo 1 sola fila).
4. Corrida manual de `sync-partidos` (redeployado): `0` registros — confirma que ya NO trae
   las 5 ligas domésticas (se las quedó SportMonks), solo copas/continentales cuando las haya.
5. Migración `0016` aplicada: `sync-fixtures-espn-diario` desapareció de `cron.job`,
   `sync-partidos-sportmonks-diario` quedó agendado a las 03:30 UTC. Verificado con `select *
   from cron.job` — 4 jobs activos (`sync-partidos` 03:00, `sync-partidos-sportmonks` 03:30,
   `sync-estadisticas` 05:00, `sync-roster` lunes 04:00).
6. `sync-fixtures-espn` NO se borró (queda desplegada, solo sin cron) por si hiciera falta
   volver atrás.

**Migración a SportMonks: CERRADA.** Nada pendiente de este trabajo salvo lo ya anotado aparte
en §5 ("Auditorías de cierre") y el uso normal del sistema en producción.

### Sesión 9 (cont.) — 2 bugs encontrados probando en vivo, ambos arreglados y desplegados

Gerardo probó la web recién migrada y encontró dos problemas reales (no relacionados entre sí):

**1) `/partidos` (y por lo tanto `/calendario`, Match Day) mostraba un partido de Nacional
(Uruguay) con jugadores de servicio CONTENIDO** (Maximiliano Silvera, Gastón Martirena) — que
NO son de Match Day y cuyo fixture no se sigue.
- **Causa raíz**: `proximos_partidos` (desde 0011/0013) nunca filtró por
  `jugadores.servicio_match_day`. La migración 0014 (Calendario General) le puso ese guardia a
  los bloques 4/5/6 de `agenda_anual` pero dejó el bloque 1 (partidos) sin tocar, asumiendo que
  `partidos_jugadores` solo tenía filas de Match Day — asunción que dejó de ser cierta: ANTES
  del fix de Sesión 8 (`abb9f98`), los sync sí creaban puentes para jugadores de Contenido.
  Quedaron 7 filas viejas (Silvera, Martirena, Aguirre, Romero, Hernández) sin limpiar.
- **Fix — migración `0017_proximos_partidos_solo_match_day.sql` (APLICADA)**: agrega
  `and j.servicio_match_day` al join de `proximos_partidos` (mismas columnas de salida, cuerpo
  exacto de 0013 + esa condición) y borra las 7 filas de puente huérfanas. `agenda_anual` hereda
  el fix gratis (su bloque 1 ya sale `from proximos_partidos`) sin tocar su propia definición.
  **El `DELETE` hizo que el auto-mode bloqueara la migración para Claude** ("Modify Shared
  Resources" — categoría distinta de "Production Deploy"/"Secret-Store Writes"; las migraciones
  puramente aditivas como 0015/0016 SÍ se pudieron correr directo). Gerardo la corrió a mano.
  Verificado post-fix: 0 filas de puente de jugadores no-Match-Day, `proximos_partidos` solo
  devuelve apodos de los 6 (Fede/Javi/Nacho/Nahitan + los 2 sin apodo corto).

**2) Escudos de clubes rivales faltantes** (Santos Laguna, Cruz Azul, etc. en "próximos
partidos" de la ficha de jugador) — mostraban iniciales en vez del escudo real.
- **Causa raíz**: `scripts/seed-escudos.mjs` arma la URL del escudo por patrón fijo de CDN
  (`case proveedor_externo`) pero solo tiene casos para `'api-football'` y `'espn'` — cualquier
  club creado con `proveedor_externo='sportmonks'` (los 67 rivales que trajo la migración de
  hoy) cae al `default: return null` y queda con iniciales para siempre, ni corriendo el script.
  SportMonks no tiene un patrón de URL fijo por id (el folder del CDN varía por equipo), así que
  extender `seed-escudos.mjs` hubiera requerido llamar a la API igual.
- **Fix (código, sin migración)**: el campo `image_path` de SportMonks viene GRATIS en el mismo
  `include=participants` que `sync-partidos-sportmonks` ya pedía — se agregó a
  `ParticipanteSportmonks`/`PartidoSportmonks` (`_shared/sportmonks.ts` /
  `_shared/sportmonks-partido.ts`, +2 tests) y `asegurarClubSportmonks` ahora lo guarda al crear
  un club Y lo completa (solo si estaba en `null`, nunca lo pisa) en los que ya existían.
  Gerardo redeployó la función y la corrió una vez más: **66 de 67 clubes rivales quedaron con
  escudo real**; el único sin escudo (Deportes Concepción, Chile) es porque SportMonks mismo no
  tiene esa imagen — cae a iniciales, comportamiento esperado del componente `Escudo`, no un bug.

Ambos fixes: build + lint + 106 tests (`npm test`) OK antes de pedir el deploy/migración.

### Sesión 9 (cont.) — 3er hallazgo: estadísticas de temporada vacías para las 5 ligas (cerrado)

Gerardo probó la ficha de Nacho Sosa (Bragantino) y vio "la temporada recién arranca, sin
partidos registrados" pese a que el Brasileirão real va por la jornada 27.

- **No es un bug nuevo de hoy**: `temporada_actual`/`totales_jugador` dependen 100% de
  `estadisticas_partido`, que solo llena `sync-estadisticas` — y esa función SOLO entiende ids
  de fixture de API-Football (llama a sus endpoints con `partido.id_externo`). Para Bragantino
  había **0 filas de `estadisticas_partido` desde siempre**, con ESPN o sin ESPN — dependía de
  que la ventana corta (~3-5 días) de API-Football llegara a pisar el mismo partido por
  casualidad, cosa que casi nunca pasaba en la práctica.
- **Lo que sí empeoró hoy**: al excluir las 5 ligas domésticas de `sync-partidos` (para no
  duplicar), se cerró del todo esa ventanita angosta — de "casi nunca" pasó a "nunca jamás".
- **Fix real, no parche**: verificado en vivo que SportMonks da minutos jugados y rating por
  `lineups[].details` (type_id 119 y 118, catálogo `GET /core/types`), y goles/asistencias/
  tarjetas por `events[]` del fixture completo (type_id 14 Goal —`related_player_id` es quien
  asistió, verificado con un gol real de Toluca—, 19 Yellowcard, 20/21 Redcard). Se agregó
  `extraerEstadisticaSportmonks` (`_shared/sportmonks-partido.ts`, 8 tests nuevos, mismo
  contrato que `extraerLineaJugador` de API-Football: suplente no usado → `null`, no cuenta el
  partido) y `sync-partidos-sportmonks` ahora hace upsert de `estadisticas_partido` junto con el
  puente de convocatoria — sin llamadas extra, todo sale del mismo `include` que ya se pedía
  (se sumó `lineups.details` y `events`).
- Smoke-test contra datos reales (no Supabase): gol de Helinho atribuido correctamente (1 gol,
  1 amarilla), asistencia de Santiago Simón correcta (1 asistencia) — verificado con el partido
  real Toluca-Monterrey de enero 2026. 113 tests, build y lint OK.
- Sin migración nueva (la tabla `estadisticas_partido` ya existía con las columnas que hacen
  falta) — solo requiere redeploy de `sync-partidos-sportmonks`.

**Con esto, las 5 ligas domésticas quedan con cobertura completa y autosuficiente vía
SportMonks: fixtures, convocatoria Y estadísticas — ya no dependen en nada de API-Football.**

**Remate: la ventana de 300 días atrás reventó el límite de ejecución del Edge Function.**
Al desplegar y correr `sync-partidos-sportmonks` con `VENTANA_ATRAS_DIAS=300`, los 6 clubes
juntos (con `lineups.details` + `events` de cada fixture, mucho más pesado que antes) superaron
el límite de Supabase: `HTTP 504 IDLE_TIMEOUT ("Request idle timeout limit (150s) reached")`.

- **Fix — separar "mantener al día" de "backfill histórico"**: la función volvió a una ventana
  chica (**14 días atrás**, no 3 ni 300) — alcanza para re-resolver un partido recién terminado
  sin reprocesar la temporada. La lógica de escritura (antes duplicada dentro de `index.ts`) se
  extrajo a `_shared/sportmonks-sync-db.ts` (`CLUBES_SPORTMONKS`, `asegurarClubSportmonks`,
  `sincronizarFixture`, `actualizarPuente`) — sin nada de `Deno.*`, así que tanto la Edge
  Function como un script de Node la importan igual (ya venía probado que Node importa estos
  `_shared/*.ts` directo, sin transpilar).
- **`scripts/backfill-historico-sportmonks.mjs`** (nuevo, `npm run backfill:sportmonks`): corre
  LOCAL, sin el límite de tiempo del Edge Function, con ventana de 400 días atrás / 300
  adelante. Corrido una vez: **534 filas afectadas** (72/57/55/17/41/68 fixtures por club).
  Verificado en `temporada_actual`: los 6 representados pasan de "sin datos" a números reales
  — Nacho Sosa 15 partidos/411', Nahitan Nández 23 partidos/6 goles/8 asistencias, etc.
  Es un backfill de una vez, no un cron — no hace falta volver a correrlo (la función diaria
  mantiene todo al día desde acá en adelante).

Redeploy final de `sync-partidos-sportmonks` con la ventana chica + el refactor: 113 tests,
build y lint OK, verificado que la corrida normal (14 días) ya no se acerca al límite de tiempo.

### Sesión 9 (cont.) — 4° y 5° hallazgo: temporada real (no año calendario) + duplicados

**4° — Gerardo preguntó si los números pueden ser "por temporada" en vez de "por año".** Ya
estaba anotado como pendiente desde la migración `0007` (arranque del proyecto): sin concepto
de temporada en el esquema, `temporada_actual` aproximaba con AÑO CALENDARIO. Funciona más o
menos para Brasil/Chile (~año calendario) pero mezclaba DOS temporadas reales para México/
Bélgica/Arabia (partida, ~agosto-mayo): el Clausura que termina en mayo + el Apertura que
arranca en agosto, sumados como si fueran una sola "temporada 2026".

- **Fix — migración `0018` (aplicada)**: `partidos.temporada_externa` (season_id real de
  SportMonks, NULL para copas/API-Football) + `temporada_actual` reescrita: agrupa por la
  temporada VIGENTE de cada competencia (la del partido guardado más cercano a "ahora") cuando
  se conoce, año calendario como antes cuando no (copas). `sincronizarFixture` ahora guarda
  `temporada_externa` en cada upsert. Backfill re-corrido (`npm run backfill:sportmonks`,
  idempotente — actualiza las filas ya existentes) para completar la columna en los 409 partidos
  que ya estaban guardados.
- **Verificado con números reales**: Fede (Toluca) 21→**9 partidos**, Nahitan Nández (Arabia,
  la liga recién arrancó su temporada nueva) 23→**1 partido**. Bragantino/Colo-Colo (ligas ~año
  calendario) sin cambios, como corresponde.

**5° — al investigar esto, aparecieron 117 partidos duplicados** en las 5 ligas domésticas:
~110 de ESPN (el puente retirado hoy, migración 0016, nunca se le borraron los datos) + ~13 de
API-Football (de antes del filtro `LIGAS_DOMESTICAS_SPORTMONKS` de hoy), 4 de ellos con
`estadisticas_partido` propia duplicando conteos de Fede/Kevin Amaro/Martín Fernández frente a
la fila (mejor) de SportMonks del MISMO partido real.

- **Riesgo, no solo prolijidad**: `proximos_partidos` desempata prefiriendo SIEMPRE
  `api-football` — tenía sentido cuando ESPN no daba convocatoria/stats; hoy es al revés
  (SportMonks es la fuente completa). Dejar vivas las filas viejas es un riesgo silencioso de
  que alguna vuelva a "ganar" el desempate.
- **Migración `0019` (escrita, BLOQUEADA para Claude — "Modify Shared Resources", tiene
  `DELETE`)**: borra `partidos` de esas 5 ligas con `proveedor_externo != 'sportmonks'`
  (`on delete cascade` limpia `partidos_jugadores`/`estadisticas_partido` de esas filas solo).
  — **pendiente que Gerardo la aplique**: `npm run migracion supabase/migrations/0019_limpiar_duplicados_ligas_sportmonks.sql`

### Sesión 9 (cont.) — Excel: fichaje/debut de 5 de Contenido + hallazgos 6°/7°

Gerardo cargó en la hoja "Nuevos" del Excel las fechas de fichaje que faltaban desde la
Sesión 6 para Rodrigo Aguirre, Abel Hernández, Gastón Martirena, Maximiliano Silvera y Franco
Romero (Sergio Rochet y Luis Mejía, de la lista original de `seed-jugadores-contenido.mjs`,
nunca se llegaron a sembrar — no aplica). `scripts/actualizar-fichajes-contenido.mjs` (nuevo,
corrido) las transcribió a la base — no lee el `.xlsx` directo (instalé `xlsx` con `--no-save`
solo para inspeccionar el archivo puntualmente, después desinstalado; el importador completo
sigue aparte y pendiente). Martirena además necesitaba `debut` (la hoja tenía solo "mayo de
2022", Gerardo confirmó el día exacto por chat: 24 de marzo de 2021).

**6° hallazgo — el hover de esos 5 en la grilla sigue en "—" (Partidos/Asist/Goles).** No es un
bug: `totales_jugador` (0003) es `jugadores.carrera_*_base` (manual) + lo sincronizado, y da
`NULL` si la base nunca se cargó (nunca 0 inventado). Revisé la hoja "Hitos" del Excel — tiene
carrera completa (partidos/goles/asistencias, fuente Transfermarkt) para los 6 de Match Day,
pero **nunca tuvo una fila para estos 5 de Contenido**. Falta que la agencia pase esos 3 números
por jugador (de Transfermarkt, mismo criterio que ya se usó) — anotado, no resuelto.

**7° hallazgo — el label "Este año (2026)" no reflejaba la temporada real** ni siquiera después
de 0018 (la métrica ya era correcta, la palabra no). Migración `0020` (aplicada): 2 columnas
nuevas en `temporada_actual` (`temporada_anio_desde`/`hasta`, rango de años de TODA la
temporada vigente — no solo lo ya jugado, así sale completo aunque la temporada haya arrancado
hace poco) + `FichaJugador.tsx` muestra "Temporada 2026-2027" cuando cruza el año calendario
(Bélgica/Arabia, verificado con Amaro/Nández vía browser-automation) o sigue con "Este año
(2026)" cuando no (Brasil/Chile, y México — ahí SportMonks modela Apertura/Clausura como 2
temporadas separadas que no cruzan año cada una, así que el NÚMERO ya es el del torneo en
curso aunque la palabra siga diciendo "año" en vez de "Apertura"). Verificado con Pereira
(Toluca): sigue "Este año (2026)", correcto. Build + lint + 113 tests OK.

**Ampliación — Gerardo pidió que Liga MX diga "Apertura"/"Clausura" en vez de "Este año".**
SportMonks no da ese nombre como texto (`GET /seasons/{id}` solo da "2025/2026"/"2026/2027",
el año "académico" — verificado en vivo: la temporada actual `28009` se llama "2026/2027" pero
`starting_at: 2026-07-17` es claramente el Apertura). Migración `0021` (aplicada):
`temporada_actual` gana `temporada_inicio` (fecha real de arranque de la temporada vigente).
Nueva función pura `lib/jugadores/etiqueta-temporada.ts` (`etiquetaBloqueTemporada`, 7 tests):
Liga MX (`clubPais === 'México'`) deriva "Apertura"/"Clausura" + año del MES de arranque
(jul-dic / ene-jun); el resto sigue la regla de 0020 (cruza el año → "Temporada AAAA-AAAA";
si no → "Este año (AAAA)"). Verificado con browser-automation: Pereira y Martín Fernández
(Toluca/Atlante) → "Apertura 2026"; Nández (Arabia) sigue "Temporada 2026-2027". 120 tests,
build y lint OK.

### Sesión 7 — Calendario General (2026-09-10)

- [x] ~~Implementar el spec~~ — hecho 2026-09-10 (subagent-driven, 13 commits). Ver §4.
- [ ] **Push + deploy + QA de navegador.** Los 13 commits están en `main` local sin pushear.
      Al pushear, Vercel despliega. Falta el QA de navegador con login real
      (`/calendario-general` con datos, `/jugadores` con las 7 tarjetas "Contenido", buscador,
      Match Day sin cambios, mobile 390px). — **ahora**
- [ ] **`0018`** *(renumerado dos veces — `0015`/`0016` los tomó SportMonks, `0017` el fix de
      `proximos_partidos`, ambos Sesión 9)* **— bug de proyección leap-year** (lo detectó el
      review final). La expresión
      `make_date(y,1,1) + (fecha - make_date(year,1,1))` de `agenda_anual` (desde `0001`) y
      ahora `agenda_contenido` usa día-del-año → se corre ±1 día en fechas de meses
      post-febrero cruzando años bisiestos. Match Day ya lo tiene mal (cumple de Amaro Mar 4
      vs 3 real, Atlante Abr 19 vs 18, Genk Jul 2 vs 1). `proximoAniversario` (ficha slim) sí
      lo calcula bien → el grid del Calendario General discrepa con la ficha. Fix: `0017` con
      `make_date(y, mes, least(dia, último_día_del_mes))` en **ambas** vistas.
      **Arreglar `agenda_anual` cambia esas 3 fechas de Match Day en prod → necesita OK
      explícito de Gerardo** (es una corrección, pero rompe el baseline byte-idéntico). — media
- [ ] **Investigar fundaciones que no coinciden** entre la pestaña "Nuevos" del Excel y el
      seed vigente: **Atlante** ("Nuevos" 8-dic-1918 · `seed-datos-manuales.mjs` 1916-04-18) y
      **RB Bragantino** ("Nuevos" 8-ene-1928 · seed 2020-01-01, refundación Red Bull). El
      nuevo `seed-jugadores-contenido.mjs` cargó los clubes NUEVOS con las fechas de "Nuevos";
      los 6 viejos no se tocaron. Confirmar con la agencia y unificar. — media
- [ ] **`nacionalidad`/`posicion` de los 7 nuevos vs los 6 viejos.** Los 6 viejos tienen
      `posicion` en español hardcodeada (`seed-clubes-jugadores.mjs`) y `nacionalidad`
      genérica ("Uruguay"). Los 7 nuevos: `enriquecer-jugadores-contenido.mjs` traduce con
      `POSICION_ES`/`PAIS_ES`. Revisar de vez en cuando que API-Football no devuelva un valor
      fuera del mapa (quedaría en inglés). — baja
- [ ] **`/calendario-general`: franja de densidad en `–`** los 12 meses (la vista no tiene
      partidos). Opciones: ocultar la franja en esta vista (prop en `<Calendario>`), o contar
      todos los eventos en vez de solo `fuente='partido'`. Decisión de Gerardo. — baja
- [ ] **`clubes` — dup de Tigres UANL** (`espn:232` + `api-football:2279` del seed nuevo).
      Se limpia junto con los 7 dups de ESPN cuando entre API-Football Pro (ya anotado). — baja
- [ ] **Endurecer `seed-jugadores-contenido.mjs`**: el update de club no filtra
      `origen='manual'` → si un sync futuro reescribe uno de esos 4 clubes, re-correr el seed
      reasserta `nombre`/`pais` a mano. Hoy inerte. — baja

### Ronda de mejoras — Sesión 6 (2026-09-08, en curso)

9 puntos de la agencia tras revisar producción. Orden acordado con Gerardo: A–E (sin BD) →
F–H → I (con migración). Cada ítem cerrado se documenta en §4.

**Parte 1 — sin tocar la BD (HECHO 2026-09-08, ver §4):**
- [x] **A** — quitar "Fase 1" de la cabecera.
- [x] **B** — quitar el `⌘K` del botón Buscar (el atajo sigue).
- [x] **C** — quitar la "figura negra en forma de botón" al pie (era el `.toast` vacío).
- [x] **D** — invertir el icono del botón de tema (claro→luna, oscuro→sol).
- [x] **E** — botón ✕ para cerrar el buscador.

**Parte 2 — cambios de datos/lógica (HECHO 2026-09-08, ver §4):**
- [x] **F** — dos escudos (club + rival) en los resultados de partido del buscador.
- [x] **G** — tarjeta del jugador: píldora = país del club, `jug__pos` = "posición · nacionalidad".
- [x] **H** — partidos pasados fuera de "próximos" (`.or('dia_uy.gte.<hoy>,dia_uy.is.null')` en
      `repositorio-partidos.ts` + `hoyEnUruguay()`). El arreglo fino (enum `cancelado`/`aplazado`
      + UI explícita) sigue pendiente más abajo en §5.

**Parte 3 — con migración (CÓDIGO LISTO, migración SIN aplicar):**
- [x] **I** — agrupar/rotular por el **día en la sede** (no el de Uruguay) + marca `+1` estilo
      vuelos cuando el partido cruza la medianoche. Migración `0013` aplicada 2026-09-08,
      tipos regenerados. Verificado en **lista** (`/partidos`) y **calendario** (`/calendario`):
      Atlante vs Pachuca (`dia_uy` sáb 12, `dia_local_sede` vie 11) queda en **viernes 11**
      junto a Al-Qadisiyah vs Al Ettifaq; el sábado 12 NO lo tiene. `agenda_anual.dia_local_sede`
      confirmado en la BD. Si en producción se ve viejo: es deploy/caché — forzar recarga.

---

- [x] ~~Ejecutar y validar la migración `0001`~~ — hecho 2026-09-03 (ver §4 continuación).
- [x] ~~`lib/supabase/tipos-db.ts`~~ — generado 2026-09-03 (`npm run tipos:db`). Regenerar tras cada migración.
- [x] ~~Sesión auth~~ — hecho 2026-09-04 (ver §4 Sesión 2): middleware, guard, login real, menú de
      usuario + cerrar sesión. Verificado de punta a punta con las 4 cuentas.
- [x] ~~`scripts/seed-usuarios.ts`~~ — hecho 2026-09-04 como `.mjs` (ver §4 Sesión 2 y §10).
- [x] ~~Paneles de "Mi perfil" / "Cambiar contraseña" / "Notificaciones"~~ — hecho 2026-09-06
      (Sesión 4 cont.): panel "Mi cuenta" con las 3 pestañas, desde el menú de usuario. Sin
      bloque de foto (Fase 2). El ENVÍO de notificaciones es Fase 2; el panel solo guarda la
      preferencia (`perfiles.avisos`).
- [x] ~~Confirmar contra `GET /leagues` los IDs de ligas/copas/continentales; cargar `competencias`
      con su `cobertura`~~ — hecho 2026-09-04 (ver §4 Sesión 2 cont.: 15 competencias cargadas).
- [x] ~~Conectar vista `partidos` a `proximos_partidos`~~ — hecho 2026-09-04 (ver §4 Sesión 2
      cont.). Sin datos reales todavía (BD vacía hasta que corra la sync o se importe el Excel).
- [x] ~~`lib/motor-hitos` + sección "se vienen los hitos" + KPI + tag + tie-break del hero~~ —
      hecho 2026-09-05 (Sesión 2). **Base real cargada 2026-09-05 (Sesión 3)** con
      `seed-base-hitos.mjs` (corte 2026-08-29). Da 0 hitos hoy (nadie en ventana). Se
      refresca con el Excel del 5-sep (volver a correr el script con los números nuevos y
      subir `base_actualizada_en`) y, hacia adelante, con `sync-estadisticas`.
- [ ] **Refrescar la base con el Excel** — ahora **baja prioridad**: con `sync-estadisticas`
      corriendo, los partidos de club se suman solos. La base solo se re-carga de vez en
      cuando para reconciliar (editar `scripts/seed-base-hitos.mjs`, subir `CORTE`, correr).
- [x] ~~Wirear el click de `TarjetaPartido`/`HeroPartidoDelDia` para abrir el panel de detalle~~
      — hecho 2026-09-06 (Sesión 4 cont.). También la grilla de jugadores y los `.ev` de
      partido del calendario. Panel = `?panel=partido|jugador&id=…` en la URL.
- [x] ~~`supabase/functions/sync-partidos`; activar `pg_cron`~~ — hecho 2026-09-04/05 (ver §4):
      desplegada, corriendo con datos reales, cron diario probado de punta a punta.
- [x] ~~`sync-estadisticas`~~ — hecho 2026-09-05 (ver §4). Cron diario, plan free, verificado
      end-to-end. Ojo con el doble-conteo: hoy suma **todo partido en la ventana de 15 días**,
      no filtra por `base_actualizada_en`. Como la base es del 2026-08-29 y los partidos que
      procesa son de esta semana, no hay solape real — pero si alguna vez se re-carga la base
      con un corte más nuevo, hay que limpiar `estadisticas_partido` anteriores a ese corte o
      agregar el filtro. — vigilar
- [ ] `sync-agenda` — ya NO hace falta para cumpleaños/fundaciones/aniversario-selección
      (esos son manuales, cargados, y `agenda_anual` los proyecta). Quedaría solo para hitos
      derivados que no cubra ni el motor de hitos ni `sync-roster`. — baja
- [ ] **Reconciliación Transfermarkt** (opción D de la charla de Sesión 3): script/servicio
      periódico contra `felipeall/transfermarkt-api` (self-host o instancia pública) para
      refrescar totales de carrera/selección y tapar lo que API-Football no cubre. Su
      `/players/{id}/transfers` además tiene el historial completo que a API-Football le
      falta para Nacho/Javi/Martín (ver §6). — media
- [ ] `estado='parcial'`/`'error'` de `sincronizaciones` no dispara ningún aviso visible todavía
      en la UI (contexto.md: badge "Datos actualizados el {fecha}. No pudimos contactar la
      fuente."). Por ahora solo queda en la bitácora de la tabla. — media
- [ ] Revisar cada tanto si el plan free amplía la ventana de fechas de `GET /fixtures?date=`
      (hoy ~3 días) — ya no es bloqueante (ESPN cubre el hueco), pero si Pro entra, `sync-partidos`
      solo alcanza y se puede apagar el cron de ESPN. — baja
- [x] ~~**`sync-fixtures-espn` — ventana de fixtures completa**~~ — hecho 2026-09-07 (Sesión 5,
      ver §4). Desplegado y verificado en prod. Diferencia con el diseño de la Sesión 4: la
      de-duplicación es por **`(jugador, día_uy, con_selección)`**, NO por
      `(club_local, club_visitante, fecha)` — los clubes rivales de ESPN tienen otro `id_externo`
      que los de API-Football, ese trío nunca coincidiría. También se de-duplicó `agenda_anual`.
      Ventana `dates=` de ESPN: máx ~1 año, se pide 300 días.
- [ ] **Cuando entre API-Football Pro:** apagar el cron `sync-fixtures-espn-diario`
      (`select cron.unschedule('sync-fixtures-espn-diario')`); script de merge de clubes rivales
      duplicados (`clubes` con `proveedor_externo='espn'` que matchean uno de API-Football por
      nombre normalizado); opcionalmente revertir 0011. Todo el puente es aditivo. — baja
- [ ] **Estadísticas de jugador por partido/temporada — FBref** (para cuando la agencia las
      pida). Job diario contra FBref (Opta-powered, cubre las 5 ligas + Arabia), cacheado,
      `origen='derivado'`. Alternativa/complemento: reconciliación Transfermarkt (arriba). — media
- [x] ~~lista de APIs alternativas~~ — Gerardo pasó 7 (hoja 2 del Excel), evaluadas en
      Sesión 3 (ver §11). Conclusión: nada reemplaza a API-Football como primaria; lo que
      suma es **Transfermarkt** (totales de carrera en todas las ligas, Arabia incluida) y
      confirmar **ESPN + TheSportsDB** como cascada de respaldo (ya en el plan).
- [x] ~~Fotos del hero de partidos~~ — hecho 2026-09-05 (Sesión 3): 8 WebP en
      `public/heroes/`, `lib/partidos/hero-imagen.ts` las elige por `competenciaTipo`,
      `HeroPartidoDelDia` las muestra en `.hero__bg` (estilo de la demo, cero CSS nuevo).
      Los `.jpg` originales no se versionan; recambiar una = poner el original y avisar.
      Opción C (escudo difuminado) sigue pendiente para cuando haya escudos de TheSportsDB.
- [ ] **Estadio sin nombre** (caso Brasil): agregar `clubes.estadio` + `clubes.ciudad`,
      enriquecer una vez desde `GET /teams` (`venue.name`), usar como fallback cuando
      `partidos.estadio` es NULL y nuestro club juega de local. Visitante → "Sin datos". — media
- [x] ~~(a) cargar los torneos que faltan~~ — hecho 2026-09-05 (Sesión 3): `competencias`
      pasa a 19. Nuevas: Leagues Cup (772), CONCACAF Champions League (16), Saudi Super Cup
      (826), Beker van België (147). Lista por país confirmada con Gerardo (ver cabecera de
      `seed-competencias.mjs`). ⚠️ **Beker van België: API-Football no da ni fixture en el
      plan free** → los partidos de copa de Genk no llegan solos (ESPN o manual).
- [ ] **Torneos adicionales — lo que queda**: (b) `sync-partidos` que loguee "competencia
      desconocida X" cuando el `league.id` no matchea ninguna de `competencias` (hoy queda
      `competencia_id` NULL en silencio). (c) calendario/partidos agrupan/colorean por
      `competencia.tipo`. — media
- [ ] **Partido aplazado/cancelado sin fecha**: separar `aplazado`/`cancelado` en el enum
      `estado_partido` (hoy `PST`→`suspendido`, `CANC`→`sin_datos`), mapear bien en
      `_shared/estado-partido.ts`, y mostrarlo explícito en la UI ("Aplazado — sin nueva
      fecha") en vez de que el partido desaparezca. Caso real: Toluca vs Puebla se canceló
      (Toluca juega la final de Leagues Cup). La ventana de re-chequeo se deja como la
      permita el plan (~3 días) hasta que entre el pago. — media
- [ ] **Convocado sí/no al partido** (charla Sesión 3, opciones A+C): A = `GET /fixtures/lineups`
      post-hoc (XI+banco, ~40 min antes; estructurado, gratis). C = noticias (Google News
      RSS) parseadas por LLM como señal suave "según prensa", etiquetada aparte. Necesita
      esquema: `partidos_jugadores.convocatoria_origen` + nota + fuente, o tabla
      `senales_convocatoria`. — media
- [ ] Confirmar si Al-Qadsiah juega la AFC Champions League **Elite** o **Two** esta temporada
      (se cargaron las dos — la que no aplique no va a tener partidos, la sync lo resuelve
      solo). Gerardo confirmó que los clubes saudíes juegan la AFC, no la UEFA. — baja
- [x] ~~Copa de Bélgica~~ — cargada 2026-09-05 (`Beker van België`, id 147, `cobertura=false`).
      ⚠️ API-Football **no da ni el fixture** en el plan free: los partidos de copa de Genk no
      llegan solos, harían falta ESPN o carga manual.
- [ ] Liga de Expansión MX dejó de ser prioridad: Atlante (Martín Fernández) ascendió y juega
      Liga MX esta temporada — los dos clubes mexicanos de la cartera están en la misma
      competencia. Ver §9. — baja
- [x] ~~Toggle de tema claro/oscuro (persistir preferencia)~~ — hecho 2026-09-06 (Sesión 4
      cont.). Preferencia en `perfiles.tema`, leída server-side (sin flash). Falta (opcional):
      el toast "Modo oscuro/claro" de la demo y suprimir las transiciones durante el switch.
- [x] ~~Paneles laterales (partido + jugador)~~ — hecho 2026-09-06 (Sesión 4 cont.). Falta el
      **panel de perfil** ("Mi cuenta") — va con los forms de Supabase.
- [x] ~~Cablear buscador ⌘K~~ — hecho 2026-09-06 (Sesión 4 cont.). Precarga + filtro en
      cliente, resultado abre el panel. Posible mejora: navegación con ↑/↓ + Enter (hoy es
      Tab + clic/Enter, igual que la demo).
- [ ] Hacer clicables los `.pm` de "próximos partidos" de la ficha (abrir panel de partido) y
      los `.ev` de cumpleaños del calendario (abrir panel de jugador). — baja
- [ ] `scripts/importar-datos-manuales.ts` (Excel — falta el archivo en el repo). — media
- [x] ~~Vista `calendario` (`DensidadAnual`, `GrillaMes`) contra `agenda_anual`~~ — hecho
      2026-09-05 (Sesión 3); `.ev` de partido clicables 2026-09-06. Falta afinar la altura de
      las celdas vacías (crecen con la fila más alta, igual que la demo).
- [x] ~~Vista `jugadores` (grilla del plantel) + ficha `/jugadores/[jugadorId]`~~ — hecho
      2026-09-06 (Sesión 4); clic en la tarjeta abre el panel lateral. Falta: `.jug`/ficha con
      foto grande en la cabecera cuando haya mejores fotos.
- [x] ~~Cargar `debut` profesional / `fichaje` / `instagram` de los 6~~ — hecho 2026-09-06
      (Gerardo los agregó a la hoja 1 del Excel). `seed-datos-manuales.mjs` ampliado para
      cubrir todos los campos manuales de la hoja 1 (nacimiento + debut + fichaje + instagram
      de jugadores, fundación de clubes) y corrido. La ficha ya muestra "Años en el club" /
      "Años de carrera" / handle de IG con datos reales. Instagram guardado como `@handle`.
- [ ] **`temporada_actual` es año calendario, no temporada real** — para Bélgica/Arabia
      (~ago–may) parte la temporada al 1-ene. Afinar al corte de cada competencia cuando
      importe (hoy con datos ralos da igual). La ficha lo rotula "Este año (AAAA)" para ser
      honesta. — baja
- [ ] Fotos de jugadores de mayor resolución (Gerardo consiguió 6; `amaro` 402×497 y
      `pereira` 495×619 quedan blandas al escalar). Recambio: ver `public/jugadores/LEEME.md`. — baja
- [ ] Tests de zona horaria en fines de semana de cambio de hora. — media

### 💡 Ideas para la etapa de mantenimiento (NO son de Fase 1 — solo anotadas)

- **Sección "Noticias" (propuesta de Gerardo, 2026-09-30).** Noticias de los jugadores de la
  cartera y de la selección uruguaya (+ fixtures), en una sección propia. Pensada para el
  mantenimiento de la web, no para esta entrega.
  - **Spike (Claude, 2026-09-30, solo lectura): SÍ se puede, gratis.** Google News RSS
    (`news.google.com/rss/search?q=<término> when:7d&hl=es-419&gl=UY&ceid=UY:es-419`, sin clave)
    devolvió notas recientes y en español: "Nahitan Nández" 12, "Maxi Silvera" Nacional 6,
    "selección uruguaya" 100 — cada una con título, medio, fecha y link. Las noticias de ESPN
    (`site.api.espn.com/.../news`) NO sirven: en inglés, viejas y poco relevantes.
  - Forma propuesta: tarjetas con título + medio + fecha que abren la nota en el sitio original
    (no se copia el texto → sin problema de derechos); filtros por jugador y "Selección".
  - A resolver cuando se haga: ruido/homónimos (con "Maxi Silvera" salió una de Maximiliano
    Gómez → afinar búsqueda por nombre + apodo + club), agrupar la misma noticia de varios medios,
    RSS no oficial (puede cambiar → avisarlo en el cartel del Administrador), el RSS no trae
    imágenes.

## 6. Bugs conocidos / cosas a vigilar

- **Sedes de partidos incorrectas o incompletas — PENDIENTE DE VERIFICAR** (reportado por
  Gerardo 2026-09-24, revisando la web). Consulta de solo lectura a `partidos` (todo viene de
  SportMonks, `estadio`/`ciudad` tal cual los guarda `sync-partidos-sportmonks`):
  | Partido | En la base | Problema |
  |---|---|---|
  | Atlante vs Monterrey (2026-09-26) | `Mexico City Stadium` / `Mexico City` | Es el Azteca/Banorte con el nombre neutral FIFA (Mundial 2026). Nombre no es el que usa la agencia. |
  | Cruz Azul vs Toluca (2026-09-26) | Cruz Azul local, `Mexico City Stadium` | **Confirmado por Gerardo:** Estadio Banorte (antes Azteca), Cruz Azul local → sede y localía OK; solo el nombre neutral FIFA, igual que Atlante. |
  | Atlético Mineiro vs Bragantino (2026-10-03) | `Arena MRV` / ciudad `null` | Nombre OK; falta ciudad (Belo Horizonte) → la web muestra "sin dato". |
  | Tigres vs Toluca (2026-10-10) | Tigres local, `Estadio Universitario` / ciudad `null` | Falta ciudad (Monterrey). Gerardo ve a **Toluca como local en pantalla** aunque la base dice Tigres → revisar si la UI pone primero al club del representado (¿`es_local` mal usado?). |
  | Al Kholood vs Al-Qadisiyah (2026-10-09) | Completo | ✅ correcto |
  **Pedido de Gerardo (2026-09-24): generar TODOS los estadios de las 5 ligas una sola vez**,
  para no revisarlo cada semana y que nunca salga "sin dato". Verificado en vivo
  (`/teams/seasons/{currentSeason}?include=venue.city`): SportMonks da estadio + ciudad de
  **88/90 equipos** (faltan ciudad: Deportes Limache, Al Kholood → a mano). Hallazgos:
  - El "sin dato" es NUESTRO: el sync no pide `venue.city` en los fixtures; el venue del equipo
    sí la trae (Arena MRV → Belo Horizonte; Tigres → Estadio Universitario de Nuevo León, San
    Nicolás de los Garza).
  - Nombres neutrales FIFA (Mundial 2026) en más de un estadio: `Mexico City Stadium` (Banorte/
    Azteca), `Monterrey Stadium` (BBVA), probablemente Guadalajara (Akron).
  - NO asumir siempre "estadio del local": SportMonks tiene a Atlante con sede en Cancún, pero
    Atlante-Monterrey se juega en el Banorte. Regla: **sede del fixture primero; si falta, venue
    del club local**; luego aplicar alias.
  **Propuesta acordada para la próxima sesión (~medio día, corrección de datos):** 1) seed único
  de los 90 estadios (nombre + ciudad) → Gerardo revisa los nombres una vez; 2) tabla de alias
  de nombres FIFA → nombre local; 3) `sync-partidos-sportmonks`: incluir `venue.city` + fallback
  al venue del local + alias (requiere deploy por Gerardo); 4) backfill de partidos existentes;
  5) revisar por qué la UI muestra a Toluca como local en Tigres-Toluca. Gerardo decide si va
  en la próxima sesión o junto con la lista de la agencia (fecha límite ~2026-10-04).

- **Proyección de aniversarios ±1 día cruzando años bisiestos** (preexistente desde `0001`,
  lo heredó `agenda_contenido` en `0014`). Los bloques de cumpleaños / aniversarios de
  `agenda_anual` y `agenda_contenido` proyectan con
  `make_date(y,1,1) + (fecha - make_date(año_origen,1,1))` = día del año, que no es estable
  entre años bisiestos y no. Regla: una fecha posterior a febrero cuyo **año de origen** es
  bisiesto se ve +1 día en años no bisiestos; si el año de origen no es bisiesto, se ve −1
  día en años bisiestos. Hoy en Match Day: cumple de Kevin Amaro Mar 4 (real Mar 3), Atlante
  Abr 19 (real Abr 18), Genk Jul 2 (real Jul 1). Como las dos vistas comparten la expresión,
  el gate de Sesión 7 dio vacío igual (el bug está en ambos lados). `proximoAniversario`
  (`lib/jugadores/datos-contenido.ts`, ficha slim) sí lo hace bien con `base.set({year})` →
  el grid del Calendario General y la ficha slim discrepan por un día en esas fechas. Fix =
  `0015` en ambas vistas con `make_date(y, extract(month from d), least(extract(day from d),
  último_día_del_mes))` (el `least` es obligatorio: `make_date(y,2,29)` tira error en años no
  bisiestos). Corrige 3 fechas de Match Day → **necesita OK de Gerardo** (ver §5).
- **`sync-roster` flaggea `revisar` a Nacho / Javi / Martín cada semana** (no toca datos):
  API-Football no tiene su traspaso reciente a Bragantino / Colo-Colo / Atlante — su último
  `/transfers` apunta a Peñarol / Boston River (viejo). La guarda de reciencia (200 días)
  hace bien en no auto-aplicarlo, pero lo reporta en `sincronizaciones.parametros.sospechas`.
  Se resuelve solo cuando API-Football sume esos traspasos, o con la reconciliación
  Transfermarkt (§5), o suprimiéndolos a mano si molesta. Revisar la primera bitácora y
  decidir.
- **Migraciones `0004`/`0005` aplicadas directo con `scripts/aplicar-migracion.mjs`** (como
  `0001`-`0003`), no con el CLI de Supabase — mismo apunte de abajo si algún día se adopta
  `supabase db push`.
- **`partidos_jugadores` no tiene columna `id`** — la PK es compuesta `(partido_id, jugador_id)`.
  Cualquier `.update()` sobre esa tabla se filtra por las dos columnas, no por un `id`.
- **`estadisticas_partido` hoy no filtra por `base_actualizada_en`**: procesa todo partido en
  la ventana de 15 días. No hay solape hoy (la base es del 28-ago y los partidos son de esta
  semana), pero si se re-carga la base con un corte más nuevo, `seed-base-hitos.mjs` tendría
  que borrar las filas de `estadisticas_partido` anteriores al nuevo corte.
- **`sync-roster` NO reasigna `partidos_jugadores` viejos** cuando un jugador cambia de club:
  los partidos que ya estaban puenteados quedan como estaban (correcto — jugó ese partido
  con el club anterior). Solo los fixtures futuros salen con el club nuevo (vía la vista).
- **Migración `0001` aplicada directo con `scripts/aplicar-migracion.mjs`, NO con el Supabase CLI.**
  No quedó registrada en `supabase_migrations.schema_migrations`. Si más adelante se adopta
  `supabase db push` para migraciones nuevas, hay que hacer `supabase migration repair --status
  applied 0001` (o renombrar a timestamp) para que no intente re-aplicar 0001.
- `agenda_anual` proyecta cumpleaños/aniversarios en una ventana de años **[-1, +2]** respecto de
  hoy; si el calendario navega más lejos, ampliar el `generate_series` de la vista.
- **`proximos_partidos` no filtra por fecha ni por estado** (es un JOIN plano de `partidos`).
  El repositorio (`repositorio-partidos.ts`) filtra `estado != 'finalizado'` en la consulta —
  si se necesita el histórico completo alguna vez, es un método nuevo, no tocar `listarProximos`.
- La vista `proximos_partidos` no expone el país de la competencia (`competencias.pais`) — las
  tarjetas de partido muestran solo el nombre, sin "· país" como la demo. Si hace falta, es
  agregar la columna a la vista (migración nueva), no algo que se resuelva en el frontend.
- **`.gitignore` ignora `*.xlsx`** (el Excel de datos manuales no se versiona). Si en algún
  momento se quiere versionar un ejemplo anonimizado, ajustar la regla.
- **`.gitignore` ignora `*.xlsx`** (el Excel de datos manuales no se versiona). Si en algún
  momento se quiere versionar un ejemplo anonimizado, ajustar la regla.
- Tests de zona horaria en los fines de semana de cambio de hora (marzo/octubre Europa,
  marzo/noviembre Norteamérica) — la hora en Uruguay no debe desfasarse.
- El warning `no-page-custom-font` en `app/layout.tsx` está silenciado a propósito (fuentes por
  `<link>` para no tocar los tokens de la demo).
- **Cosmético:** el `.toast` vacío del shell asoma un pixel en el borde inferior (su
  `transform:translate(-50%,140%)` no lo tapa del todo sin contenido). Se resuelve solo al
  cablear los toasts; si molesta antes, no renderizar `#toast` hasta que tenga contenido.

## 7. Decisiones de arquitectura ya tomadas (no reabrir sin motivo)

- **Supabase** como backend único (Postgres + Auth + Storage + Edge Functions) — free tier, todo en una.
- **Patrón repositorio** entre frontend y datos. El frontend SIEMPRE lee de Postgres, nunca de una API externa.
- **Cascada de fuentes:** API-Football (primaria) → ESPN → TheSportsDB → manual → "Sin datos".
- **Modelo híbrido de origen:** cada tabla externa lleva `origen` (`api`|`manual`|`derivado`),
  `proveedor_externo`, `id_externo`, `payload_crudo jsonb`, `sincronizado_en`. Upsert idempotente por `(proveedor_externo, id_externo)`.
- **Zonas horarias:** Luxon + IANA. Guardar `inicio_utc timestamptz` + `zona_horaria_evento` (IANA de la sede).
  `ZONA_AGENCIA = 'America/Montevideo'` (sin DST). Cero offsets fijos, cero siglas de zona como dato.
- **Timestamps:** siempre `timestamptz`, nunca `timestamp`. Conexión Postgres en UTC.
- **RLS estricta** en todas las tablas de `public`. Sin política = sin acceso. `service_role` solo en
  Edge Functions y scripts de servidor, jamás en el navegador.
- **Cero invenciones:** si la fuente no da el dato → "Sin datos". Nunca `0` por defecto. Estadísticas NULL-ables.
  Helper `mostrar(v) => v ?? 'Sin datos'`. Componente único `EstadoSinDatos`.
- **Respetar la demo al 100 %:** clases CSS, estructura HTML y variables de diseño de `demo-fase1.html` no se tocan.
- **Idioma español** en identificadores, componentes y comentarios. Vistas: `partidos`, `calendario`, `jugadores`.
- **`pg_cron`** solo agenda y dispara (via `pg_net` → `http_post` a Edge Function). No hace HTTP a terceros ni parsea JSON.
- Si una sync falla del todo: escribir `sincronizaciones` con `estado='error'`, **no tocar datos existentes**, responder 200.

## 8. Credenciales / accesos (SOLO referencias, nunca valores reales)

- `gh` CLI autenticado como `GerardoMexDev` (scopes: repo, read:org, gist).
- **Proyecto Supabase `thplgzufenxrzegwfxkg`.** URL + anon key + service_role + DB password +
  access token están en **`.secretos/.env`** (carpeta gitignored entera). El mismo set va en
  variables de entorno de Vercel y de las Edge Functions cuando toque — nunca en el repo.
  - ⚠️ El service_role y el DB password se compartieron en texto plano en el chat. Con el repo
    público, conviene **rotarlos** en el dashboard antes de cargar datos reales (el anon key no
    importa: es público por diseño, lo protege la RLS). Recordatorio en `.secretos/notas.md`.
- `SUPABASE_ACCESS_TOKEN` (`sbp_…`) en `.secretos/.env`. **Vence 2026-12-31** — renovar antes.
- API key de API-Football (plan free): **conseguida, verificada y ya en uso**. En
  `.secretos/.env` (`API_FOOTBALL_KEY`) — Gerardo la puso directo en el archivo, nunca pasó por
  el chat — **y también como secret del proyecto Supabase** (`supabase secrets set`), que es
  lo que lee `sync-partidos` en producción. Nunca en el repo ni en el cliente.
- `SYNC_FUNCTIONS_SECRET`: generado en la Sesión 2, en `.secretos/.env` y como secret de
  Supabase — autentica el header `x-sync-secret` de `sync-partidos`. También vive una copia en
  **Supabase Vault** (`sync_functions_secret`, ver `scripts/configurar-vault-cron.mjs`) para que
  `pg_cron` la use sin que quede en texto plano en ninguna migración.
- Contraseña de las 4 cuentas demo: **`demo1234`** (confirmada). Compartida SOLO para demo cerrado;
  antes de uso real, credenciales individuales fuertes.

## 9. Notas de contexto de negocio

- La agencia opera **siempre en hora de Uruguay** (`America/Montevideo`, UTC−3, sin horario de verano).
  Los jugadores están en ligas que sí aplican DST (Bélgica, parte del año México) → un mismo "20:00 local"
  cae a distinta hora de Uruguay según el mes.
- Un partido puede involucrar a **más de un** representado (ej. Toluca vs Atlante) → tabla puente `partidos_jugadores`.
- Si un jugador cambia de club, **sus partidos lo siguen** (la vista `proximos_partidos` resuelve club desde el jugador).
- `partidos.tentativo = true` si `inicio_utc` está a > 90 días (el fixture se confirma por semestre).
- Cartera Fase 1 (6 jugadores / 6 clubes / 6 países): Nahitan (Al-Qadsiah, Arabia), Fede Pereira (Toluca, México),
  Nacho Sosa (Red Bull Bragantino, Brasil), Javi Mendez (Colo-Colo, Chile), Kevin Amaro (KRC Genk, Bélgica),
  Martin Fernandez (Atlante, México). Cumpleaños y fundación de club vienen del Excel (`origen='manual'`).
- **Atlante (Martín Fernández) juega Liga MX esta temporada, NO Liga de Expansión MX** — ascendió
  y su torneo actual es el de Primera División (confirmado por Gerardo 2026-09-04). Con esto, los
  dos clubes mexicanos de la cartera (Toluca y Atlante) están en la **misma** competencia (`id_externo`
  `262`, Liga MX). `contexto.md` (§ arquitectura, escrito antes de este ascenso) todavía habla de
  "6 ligas + Liga de Expansión MX" como si fueran competencias separadas de la cartera — esta nota
  la corrige; no se reescribió `contexto.md`. `competencias` ya tiene cargada Liga de Expansión MX
  (`id_externo` `263`) igual, por si el roster vuelve a tocarla — **no es prioridad** por ahora.
- Zonas IANA de la cartera: `Asia/Riyadh`, `Europe/Brussels`, `America/Mexico_City`, `America/Sao_Paulo`,
  `America/Santiago`, `America/Montevideo`.
- Registro público de Auth deshabilitado. Confirmación de email desactivada. Login acepta el nombre y la app
  le agrega el dominio `@footballfirst.uy`.
- Huecos conocidos donde se muestra "Sin datos" (nunca inventar): pre-listas de convocatoria, juveniles/reservas,
  rendimiento individual en copas poco cubiertas, lesiones con detalle.
- **Un partido "pertenece" al día en que se juega EN LA SEDE**, no al día en Uruguay (confirmado por
  Gerardo 2026-09-08). Ej.: Atlante vs Pachuca, viernes 21:00 en México, se lista/rotula en **viernes**
  aunque en Uruguay sean las 00:00 del sábado. La hora de Uruguay se sigue mostrando, con una marca
  `+1` estilo vuelos para avisar del cambio de día. Implementado en el punto I de la Sesión 6
  (`dia_local_sede` en las vistas + `marcadorCambioDeDia`).

## 10. Lecciones técnicas aprendidas (se acumulan, no se borran)

- **CSS de la demo = `<button>`, no `<a>`.** El CSS estiliza `.nav button`, así que `Nav.tsx`
  usa `<button onClick={router.push()}>`, no `<Link>`. Mismo criterio para cualquier control
  de la demo que sea `button`.
- **Fuentes por `<link>` en el `<head>` del layout raíz**, no `next/font`: `next/font` genera un
  nombre de familia con hash y habría que editar `--display`/`--ui` en `tokens.css` (prohibido).
  En App Router el `<head>` del layout raíz persiste entre vistas, así que no hay penalidad real.
- **Importar CSS desde fuera de `app/`** funciona: `import '@/styles/tokens.css'` en el layout raíz.
- **`@supabase/ssr`**: el callback `setAll` de cookies hay que tiparlo a mano
  (`{ name; value; options: CookieOptions }[]`) o `next build` falla por `implicit any`.
- **Extraer CSS con `sed -n '11,39p'` / `'40,411p'`** mantiene el archivo byte a byte; no copiar
  a mano bloques largos de la demo.
- **Conexión a Postgres de Supabase:** el pooler IPv4 (`aws-...pooler.supabase.com`) necesita
  saber la región; la conexión **directa** `db.<ref>.supabase.co:5432` con `ssl:{rejectUnauthorized:false}`
  funcionó sin más (esta máquina resuelve IPv6). Postgres **17.6** → `security_invoker` y
  `unique nulls not distinct` disponibles.
- **`supabase gen types`** en CLI 2.116: con `--db-url` exige un runtime de contenedores (Docker);
  con `--project-id` exige `SUPABASE_ACCESS_TOKEN`. Sin Docker, el camino es el access token
  (ver `scripts/generar-tipos.mjs`).
- **Secretos en `.secretos/` + `process.loadEnvFile('.secretos/.env')`** (Node ≥ 20.12) en
  `next.config.mjs` y en cada script — no hace falta `dotenv`. El config lo envuelve en
  `try/catch` para que el build de Vercel (sin el archivo) no rompa.
- **Node no ejecuta un `.cmd` sin `shell:true`** (`EINVAL`). Para llamar al CLI de Supabase en
  Windows, `spawnSync(bin, args, { shell: process.platform === 'win32' })` con args literales.
- El `<section class="vista on">` de cada page lleva `on` porque en Next cada ruta renderiza su
  propia vista (en la demo era un tab-switch con una sola `.vista.on` a la vez).
- **`seed-usuarios` quedó en `.mjs`, no `.ts`** (el plan original decía `.ts`): correrlo con
  `node` directo hubiera pedido `ts-node`/`tsx` como dependencia nueva solo para un script de un
  uso. Mismo criterio que `aplicar-migracion.mjs`/`generar-tipos.mjs` — KISS.
- **`admin.auth.admin` no tiene "buscar por correo"**: para el camino idempotente hay que
  `listUsers({ perPage })` y filtrar por `.email` en el resultado.
- **Middleware de Supabase: usar `getUser()`, no `getSession()`.** `getSession()` solo lee la
  cookie sin validarla contra el servidor de Auth; `getUser()` sí revalida el JWT — es la única
  forma correcta de proteger rutas en el middleware (lo dice la propia doc de Supabase).
- **Un script `.mjs` fuera de la carpeta del proyecto no resuelve `node_modules`** (probado con
  un script de verificación en el scratchpad de la sesión): `node` busca el árbol de módulos
  desde la ubicación del archivo hacia arriba. Cualquier script que importe dependencias del
  proyecto tiene que vivir (aunque sea temporalmente) adentro del repo.
- **Server Component que lee cookies (`auth.getUser()`) vuelve la ruta dinámica** (`ƒ` en vez de
  `○` en el build de Next) — es lo esperado: no se puede pre-renderizar algo que depende de la
  sesión de cada visitante.
- **`SupabaseClient<Database>` armado a mano no calza con el que devuelve `createServerClient`
  de `@supabase/ssr`** en esta versión instalada (supabase-js 2.115 agrega un parámetro de tipo
  extra para detectar la versión de PostgREST desde `Database.__InternalSupabase`). Un repositorio
  que recibe el cliente como `SupabaseClient<Database>` typeaba las filas como `never`. Solución:
  tipar el parámetro del repositorio como `ReturnType<typeof crearClienteServidor>` en vez de
  reconstruir el tipo del cliente.
- **`.select('col1, col2').single()` puede typear el resultado como `never`** con esta combinación
  de versiones, incluso con el cliente bien tipado. `.returns<T[]>()` **antes** de `.single()`
  (no después: `.single()` ya fija el tipo final) fuerza la forma correcta sin pelear con la
  inferencia automática de postgrest-js.
- **API-Football, plan free — límites reales, no solo el de 100 req/día**: `GET /fixtures` NO
  acepta `season` reciente (solo 2022-2024) ni `next`/`last` por equipo. `GET /fixtures?date=`
  sí anda con la temporada actual, pero solo para una ventana corta de días alrededor de "hoy"
  (~3 días — el mensaje de error trae el rango exacto). Cualquier diseño de sync sobre el plan
  free tiene que iterar por fecha, no por equipo/temporada.
- **El buscador de `GET /teams?search=` rechaza guiones y otros caracteres no alfanuméricos**
  ("Al-Qadsiah" falla; hay que probar variantes sin guion o la transliteración que use la API,
  en este caso "Qadisiyah"). `GET /players/squads?team=<id>` es más confiable que
  `GET /players?search=` para ubicar a un jugador puntual: da el plantel actual completo y se
  filtra por apellido ahí, sin choques de homónimos.
- **El reloj de una Edge Function de Supabase corre en su propia infraestructura real** y puede
  no coincidir con el de la máquina/sesión que la prueba (se vio ~1 día de diferencia). Un diseño
  que itera "hoy + N días" no puede asumir cuál es exactamente "hoy" para el proveedor externo —
  hay que seguir probando día por día y tolerar que alguno quede fuera de rango, en vez de calcular
  la ventana exacta de antemano.
- **`pg_net.http_post` tiene `timeout_milliseconds` default de 5000** — cualquier Edge Function
  que tarde más (por rate-limit de una API externa, por ejemplo) necesita pasarlo explícito o
  `pg_cron` corta la llamada a mitad de camino (`net._http_response.timed_out = true`).
- **Índices únicos parciales y Vault, mismo patrón que ya se vio con `seed-competencias.mjs`**:
  ni el `upsert` de PostgREST ni un `ON CONFLICT` simple sirven contra un índice `where ... is not
  null` — hay que buscar y decidir insert/update a mano. Y un secreto que tiene que usarlo SQL
  (acá, un job de `pg_cron`) no puede vivir en un archivo de migración versionado: va a
  **Supabase Vault** por una conexión aparte con consulta parametrizada.
- **Deno (Edge Functions) no comparte tipos con el `tsconfig` de Next.js**: hay que excluir
  `supabase/functions/**` del `tsconfig.json` raíz o `next build` falla intentando tipar
  `npm:` specifiers y globals de Deno (`Deno.serve`, `Deno.env`) que no existen en ese contexto.
- **Compartir código entre Edge Functions**: mejor `supabase/functions/_shared/` (import relativo
  simple, dentro del árbol que el CLI ya sabe empaquetar) que reusar `lib/` de la raíz del
  proyecto — evita cualquier duda sobre si el bundler de Deno va a resolver una ruta que sale de
  `supabase/functions/`. Funcionó al primer intento con `_shared/`.
- **NULL se propaga solo en una vista agregada de Postgres**: `totales_jugador` suma la base
  manual (que puede ser NULL) con lo que ya sincronizó — `null + count(...)` da `null`, sin
  escribir un `case when` para cada columna. Mismo principio de "cero invenciones" que ya
  aplicaba `mostrar()` en el frontend, pero resuelto en la base: si no se cargó el dato, ni
  siquiera hay que acordarse de chequearlo del lado de la app.
- **`dangerouslySetInnerHTML` con datos que vienen de una API es justo lo que el checklist de
  seguridad prohíbe** (contexto.md/arquitectura-fase1.html: nada de HTML crudo con datos que no
  son nuestros) — la demo arma el contexto de un hito interpolando nombre de club dentro de un
  template string con `<b>`/`<br>`; al pasar a React eso se resuelve con JSX normal (un
  componente que devuelve fragmentos), no copiando el patrón de la demo literal.
- **`GET /transfers` y `GET /players/squads` SÍ funcionan en el plan free de API-Football**
  (spike Sesión 3, `scripts/consultar-traspasos.mjs`). `GET /players/profiles` responde pero
  **sin el club actual** en free (solo nombre + nacimiento).
- **`GET /players/squads?player=` mete equipos representativos como si fueran el club**: en la
  ventana de partidos de estrellas devolvió "Liga MX All-Stars" para Fede Pereira. Falso
  positivo real, detectado al probar `sync-roster`. Por eso la detección de cambio de club usa
  **solo `/transfers`** (un all-star no genera un "transfer") + guarda por patrón de nombre
  (`/all-stars?|selecci|xi/i`) + guarda de reciencia del traspaso.
- **API-Football tiene el historial de `/transfers` incompleto para varios de la cartera**:
  no registra el paso de Nacho/Javi/Martín a su club actual (su último traspaso listado es a
  un club uruguayo, años atrás). Cualquier lógica sobre `/transfers` tiene que tolerar que el
  "último" movimiento sea viejo y no signifique nada — nunca reescribir el club por un
  traspaso fuera de ventana.
- **`node --test` corre archivos `.ts` directo** (Node 22.6+, type-stripping) — no hace falta
  vitest/jest. `npm test` = `node --test "lib/**/*.test.ts" "supabase/functions/**/*.test.ts"`.
  Warning `MODULE_TYPELESS_PACKAGE_JSON` es ruido (no se agregó `"type":"module"` para no
  tocar el resto). Para que sea testeable así, el módulo puro no importa con alias `@/` ni
  nada Deno-only — solo `luxon` o cero deps.
- **`create or replace view` sirve si NO cambian las columnas** (solo agregás filas por
  `UNION`) — conserva permisos/RLS de la vista, no hace falta `drop`. Migración `0004` recreó
  `agenda_anual` así.
- **`ALTER TYPE ... ADD VALUE` va suelto, fuera del `begin/commit`** del resto de la
  migración (PG lo permite en transacción en PG12+ pero es más limpio así). `add value if not
  exists` para que sea idempotente. Migración `0005` agregó `'roster'` a `recurso_sync`.
- **Los "0" de selección de Fede/Nacho/Javi/Martín se cargan como 0, no NULL**: son un dato
  real de Transfermarkt (0 partidos con la mayor), no un relleno por defecto. La regla "cero
  invenciones" es para cuando la fuente calla, no para cuando dice 0.
- **Diferencia de días entre dos fechas civiles (YYYY-MM-DD) NO es la "aritmética sobre
  `new Date()`" prohibida** (esa regla es para convertir instantes entre zonas). Anclás las
  dos a medianoche UTC y restás — exacto, sin DST en juego. `lib/agenda/notas-proximas.ts` y
  `_shared/roster.ts` lo hacen con un comentario que lo aclara.
- **`/fixtures/players?fixture=` y `/fixtures?id=` funcionan en el plan free** — por eso
  `sync-estadisticas` puede correr sin pagar. `/fixtures?id=` además sirve para re-chequear
  el estado de un fixture que ya se salió de la ventana corta de `/fixtures?date=`.
- **API-Football, en `/fixtures/players`, codifica "0" como `null`** en goles/asistencias/
  tarjetas: si el jugador tiene línea de stats, ese `null` es un 0 real (no "sin dato"). Pero
  `minutes`/`rating` en `null` sí son ausencia. `_shared/estadisticas.ts` distingue los dos.
- **Un error de PostgREST no es `instanceof Error`** — es un objeto plano `{message, code, …}`.
  En un `catch`, `String(e)` da `"[object Object]"`; hay que `JSON.stringify(e)` (y
  `console.error(e)` para que quede en los logs de la función).
- **Embeber una tabla en `.select()` con varias FKs candidatas hay que desambiguarlo por
  nombre de la FK**: `jugadores.club_actual_id` referencia `clubes` Y (vía los tipos
  generados) el view `proximos_partidos` dos veces, así que `.select('..., clubes(...)')`
  falla con *"Could not find a relationship between 'jugadores' and 'club_actual_id'"*. La
  forma correcta es `clubes!jugadores_club_actual_id_fkey(col, col)` — la key del JSON sigue
  siendo `clubes`. Un view no se puede embeber: `totales_jugador` se lee aparte y se mergea
  en JS por `jugador_id`.
- **Un `[param]` de ruta que es UUID hay que validarlo con regex ANTES de consultar**: si le
  llega `/jugadores/cualquier-cosa`, `.eq('id', 'cualquier-cosa')` contra una columna `uuid`
  tira `invalid input syntax for type uuid` → 500. Con la guarda, un id mal formado devuelve
  `null` → `notFound()` → 404, que es lo correcto. Un UUID bien formado pero inexistente ya
  caía en 404 solo (`maybeSingle()` → `data: null`).
- **`node --test` con type-stripping exige la extensión `.ts` en el import relativo del
  test**: `import { x } from './modulo'` → `ERR_MODULE_NOT_FOUND`; tiene que ser
  `'./modulo.ts'` (así lo hacen `notas-proximas.test.ts` y `eventos.test.ts`). El módulo en
  sí no lleva extensión en sus imports — solo los archivos `.test.ts`.
- **No correr `npm run build` con `next dev` levantado**: `build` reescribe `.next/` y el
  server de dev queda sirviendo chunks con hash viejo → cascada de 404 en `/_next/static/...`
  (no es un bug del código). Matar el dev, `rm -rf .next`, `npm run dev` de nuevo. En QA:
  primero `npm test` + `npm run build`, y recién ahí levantar el dev para `browser-automation`.
- **`.gitignore` con all-list para carpetas de assets con originales pesados**: `public/jugadores/*`
  + `!` para los 6 `.webp` procesados y el LEEME deja subir solo lo que se sirve y mantiene
  los originales (de cualquier nombre/formato) fuera del repo. Mismo criterio que `public/heroes/`,
  donde en cambio los originales simplemente se borraron.
- **Un custom hook DEBE llamarse `useXxx`, aunque el proyecto sea todo-en-español**:
  `react-hooks/rules-of-hooks` (y el análisis del compilador de React) solo tratan una
  función como hook si el nombre empieza con `use`. `usarPanel` → 5 errores de lint;
  `usePanel` compila. Es la misma clase de excepción que `className` o `useState`; queda
  documentado en la cabecera de `lib/paneles/use-panel.ts`.
- **Estado de overlay (panel/modal) en la URL, no en un store de cliente**: un search param
  (`?panel=…&id=…`) leído con `useSearchParams` hace que el panel se abra desde cualquier
  vista, que el botón "atrás" del navegador lo cierre gratis, y que la ruta propia
  (`/jugadores/[id]`) siga sirviendo el mismo contenido para enlace directo. El componente que
  lee `useSearchParams` en el layout va envuelto en `<Suspense>`.
- **Contenido del panel: endpoint JSON que reusa el mismo "cargador" que la página SSR**.
  `cargarFichaJugador(supabase, id)` lo llaman tanto `/jugadores/[id]/page.tsx` como
  `/api/paneles/jugador/route.ts` — una sola fuente de verdad para el bundle, y el route
  handler usa `crearClienteServidor()` así que RLS aplica igual que en las páginas.
- **Trampa de foco de un diálogo, mínima y sin dependencia**: `querySelectorAll` de los
  focusables dentro del panel + filtrar por `offsetParent !== null` (visibles) + en `Tab`
  redirigir de último→primero y de primero→último con `shift`. Guardar `document.activeElement`
  al abrir y restaurarlo al cerrar (si sigue en el DOM). Igual que `mostrarPanel`/`cerrarPanel`
  de la demo, sin librería de "focus-trap".
- **Un partido puede ser un derby entre dos representados** (Toluca vs Atlante): la vista trae
  una fila por representado y con `es_local` opuesto en cada una. `plegarDetallePartido` lo
  detecta (2 `club_nombre` distintos) y arma el duelo entre esos dos clubes, dejando
  `representadoEsLocal = null` (no hay "un" lado nuestro) — el panel entonces no muestra la
  línea "Local/Visitante".
- **`@supabase/ssr@0.5.2` quedó viejo frente a `supabase-js`/`postgrest-js` 2.115**: las
  LECTURAS se salvan con `.returns<T[]>()` (ya se hacía), pero un `.update({...})` tipado
  infiere `never` para el payload. Parche localizado: tipar el objeto contra
  `Database['public']['Tables']['x']['Update']` (atrapa un typo de columna) y pasarlo con
  `as never` al builder (`ToggleTema.tsx`). La solución de fondo es subir `@supabase/ssr` —
  hacerlo cuando se toque auth (afecta `middleware.ts` + los dos `cliente-*.ts`).
- **Leer sesión/cookies en el layout RAÍZ vuelve dinámicas TODAS las rutas** (incluidas `/` y
  `/login`, que eran `○` estáticas). Fue a propósito para pintar `<html data-theme>` sin
  parpadeo con `sesionActual()` (`React.cache` → una sola consulta por request, compartida con
  `app/(app)/layout.tsx`). Para una app interna sin SEO ni caché de CDN no tiene costo real.
- **`[data-theme]` en `<html>` tiene que ser un valor EXPLÍCITO** (`light` o `dark`), no
  ausente: el CSS de la demo alterna el ícono sol/luna con `[data-theme="dark"] .sol{...}` /
  `[data-theme="light"] .luna{...}` — sin atributo no se oculta ninguno.
- **El `matcher` del middleware tiene que excluir los archivos con extensión**, no solo
  `_next/static`: `matcher: ['/((?!_next/static|_next/image|favicon.ico).*)']` deja pasar el
  middleware sobre `/jugadores/nandez.webp` — en `next dev` no se nota (sirve `public/` antes),
  pero en Vercel redirige el asset a `/login` (307). Hay que sumar
  `|.*\.(?:webp|png|jpg|jpeg|gif|svg|ico|avif|woff2?)$` a la exclusión.
- **Una env var `NEXT_PUBLIC_*` que falta en Vercel no da error de build** — queda `undefined`
  en runtime. `${nombre}@${process.env.NEXT_PUBLIC_DOMINIO_LOGIN}` → `alexis@undefined` →
  "credenciales inválidas", que despista. Para valores fijos e internos, poner un fallback
  en código (`|| 'footballfirst.uy'`) y dejar la env var solo para override.
- **`router.push('?param=…')` en una ruta dinámica es un round-trip al servidor** (re-renderiza
  toda la página). En dev es instantáneo; en Vercel serverless en cold start puede tardar
  segundos. Para overlays que ya traen su contenido por su cuenta (el panel lo pide a
  `/api/paneles/*`), conviene `window.history.pushState` (Next 14.1+ actualiza
  `useSearchParams` sin re-render) — pendiente si el lag molesta.
- **Cold start de Vercel serverless**: primer hit tras inactividad = 20-35s (arranque del
  Lambda + `getUser()` del middleware + render dinámico). Warm = ~1-2s. Los tests de
  browser-automation contra producción hay que "calentarlos" (un `curl` a cada ruta antes) o
  usar timeouts de 40-60s, si no fallan por lentitud y parece un bug que no es.
- **ESPN *core* API (`sports.core.api.espn.com`), no oficial, sin key ni rate limit publicado**:
  el endpoint bueno es `/leagues/<slug>/seasons/<year>/teams/<id>/events` (lista de `$ref`),
  NO `site.api.espn.com/.../schedule` (solo pasado reciente). `/leagues/<slug>` da la temporada
  vigente ya resuelta (año calendario para bra.1/chi.1, temporada partida para bel.1/mex.1/ksa.1)
  — no hay que adivinar el año. El filtro `dates=YYYYMMDD-YYYYMMDD` es nativo pero **rechaza
  rangos de más de ~1 año** ("dates range specified is too large") — se piden 300 días. El
  `name` del evento es **"{visitante} at {local}"** en las 5 ligas (consistente). El `status`
  es un `$ref` aparte (no inline) — solo se resuelve para partidos ya empezados; los futuros
  son `programado` sin gastar la llamada. `score` también es `$ref` — fuera de alcance v1
  (marcadores los pone API-Football / `sync-estadisticas`). El país de la sede viene inline
  (`competitions[0].venue.address.country`, en inglés) → `zonaDePais` lo entiende.
- **De-duplicar dos fuentes de fixtures que NO comparten ids de club**: API-Football y ESPN
  crean cada una su propia ficha de club rival (`id_externo` distinto), así que un partido que
  llega por las dos NO se puede cruzar por `(club_local, club_visitante, fecha)`. La clave que
  sí sirve es **`(jugador, día en Uruguay, con_selección)`** — un representado no juega dos
  partidos de club el mismo día. Se resuelve en la vista (`distinct on`), read-time, así ninguna
  de las dos Edge Functions necesita saber de la otra. Costo: fichas de club rival duplicadas en
  `clubes` (no visible en UI).
- **`create or replace view` con `distinct on`**: se puede pasar de una vista sin `distinct` a
  una con `distinct on` + `order by` mientras las **columnas de salida no cambien** (nombre,
  tipo, orden). El `order by` tiene que empezar con las mismas expresiones del `distinct on`;
  los términos que siguen deciden qué fila gana. Para no colapsar dos partidos SIN fecha del
  mismo jugador, la clave de día usa `coalesce(dia_uy::text, 'sinfecha:'||p.id::text)`.
- **`partidos.es_local` sigue quedando NULL** (ni `sync-partidos` ni `sync-fixtures-espn` lo
  escriben — es ambiguo en un derby entre dos representados). El panel de partido no muestra la
  línea "Local/Visitante" para partidos de API-Football NI de ESPN; la tarjeta y el hero
  siempre muestran "{club} vs {rival}" (club primero). Si la agencia lo pide, es tarea aparte
  (poblar `es_local` cuando es inequívoco, en las dos funciones + manejar el derby).
- **Edge Function larga (~132 s la 1ª corrida de `sync-fixtures-espn`)**: `pg_net` necesita
  `timeout_milliseconds` explícito (default 5000) — se puso 300000. Las corridas siguientes son
  cortas (solo re-consultan la ventana `[−7d, +14d]`). El reloj de la Edge Function puede ir
  desviado del de la máquina que la prueba (ya visto con `sync-partidos`), pero acá no importa:
  la ventana `dates=` tiene 3 días de margen hacia atrás.
- **Cambio de esquema con la migración sin aplicar (Sesión 6, punto I):** cuando una columna
  nueva de una vista todavía no está en la BD, dejar el frontend leyéndola con `select('*')`
  (no lista explícita — PostgREST tira error si nombrás una columna inexistente) y mapear
  `fila.col ?? fila.fallback`. Así el código se puede escribir, testear, buildear y hasta
  desplegar antes de correr la migración, y "se enciende" solo cuando la migración entra. El
  `lib/supabase/tipos-db.ts` se parchea a mano con la misma forma que va a generar
  `npm run tipos:db` (columna `string | null`, en orden alfabético dentro del `Row`).
- **`next dev` sirve 404 en `/_next/static/*` si el navegador pega mientras compila la 1ª vez**
  (queda un estado corrupto: "Invariant: missing bootstrap script"). Solución: matar el server,
  `rm -rf .next`, relanzar, y **calentar las rutas con `curl` hasta 200/307** antes de abrir
  `browser-automation`. En Git Bash `pkill -f "next dev"` no siempre mata el proceso en
  Windows — usar PowerShell `Get-CimInstance Win32_Process ... | Stop-Process`.

## 10b. Intentos fallidos — no repetir

> Regla de la metodología: todo intento que falla se anota ACÁ en el momento, con el motivo
> exacto y qué hacer en su lugar. Se lee al iniciar cada sesión. Creada en Sesión 11.

| Qué se intentó | Por qué falló | Qué hacer en su lugar |
|---|---|---|
| `npm run deploy:funcion` / `supabase secrets set` desde Claude | Bloqueado por el auto-mode ("Production Deploy" / "Secret-Store Writes") | Dejar todo verificado y pasarle a Gerardo `npm run deploy:funcion -- <nombre>` o `npm run secrets:edge -- <NOMBRE>` |
| Migración con `DELETE` desde Claude (`0019`) | Bloqueado por el auto-mode ("Modify Shared Resources") | Gerardo la aplica (terminal o SQL Editor de Supabase) y Claude verifica con una consulta de solo lectura |
| Deployar una Edge Function sin revisar sus secrets | Falló en prod con "Invalid token": la key estaba solo en `.secretos/.env` | Antes de dar por hecho un deploy, confirmar que cada env var nueva está subida como secret de Supabase |
| `npm run migracion` / conexión `pg` directa a `db.<ref>.supabase.co` (2026-09-24) | `ETIMEDOUT`: esa conexión es solo IPv6 y la red del día no tenía IPv6 | Para leer: `supabase-js` con service role (REST, IPv4). Para aplicar migraciones: SQL Editor del panel de Supabase. **Repetido 2026-10-27** con `npm run test:tickets` ("timeout expired"): los tests de base también dependen de esa conexión |
| Buscar la carrera completa de un jugador en SportMonks (2026-09-24) | El plan Starter solo tiene temporadas de sus 5 ligas; homónimos (Franco Romero n. 2000) | Carrera histórica = siempre manual (Transfermarkt → hoja "Hitos" del Excel) |
| Matchear jugadores por substring (`.includes('nández')`) | Coincidió con Nández y con Fernández del mismo plantel | Matchear por token completo del apellido + fecha de nacimiento |
| Transcribir el roster del Excel a mano en seeds (Sesión 8) | 3 jugadores mal cargados | Releer el Excel al momento de cargar y verificar en la base después del seed |
| Test de RLS "sin sesión no lee X" aceptando cualquier error (Sesión 12) | Pasaba con una tabla inexistente (`notas_agenda`): no probaba nada | Aceptar solo error `42501` o lista vacía, y un test de control con service_role que confirme que la tabla tiene filas |
| Confiar en que `contexto.md` refleja la config de Supabase Auth (Sesión 12) | Decía "registro deshabilitado" y en prod estaba encendido | Verificar en vivo: `GET /auth/v1/settings` (lo hace `npm run test:seguridad`) |
| Detener `npx next start` con TaskStop (Sesión 12) | Mata el wrapper `npx` pero el `node … next start` hijo sigue vivo con el build VIEJO → el siguiente `next start` falla (puerto ocupado) y el QA ve chunks 400 | Después de TaskStop, cerrar el proceso hijo: `Get-CimInstance Win32_Process` filtrando `*next*start -p*3100*` → `Stop-Process` |
| `npm run build` / `next start` de Claude mientras Gerardo tiene `npm run dev` abierto (Sesión 12) | Comparten `.next`: el build pisa la caché del dev → "Cannot find module './260.js'" en el navegador de Gerardo | Antes de compilar, preguntar si hay un `npm run dev` abierto; si lo hay, pedir que lo corte antes (o verificar con el dev de él en vez de compilar). Arreglo: Ctrl+C, borrar `.next`, `npm run dev` |
| `npm run migracion …0022…` desde Claude (Sesión 12, con OK de Gerardo) | Bloqueado por el auto-mode ("Production Deploy"). Inconsistente: la `0024` pasó ese mismo día | Tratar toda migración como algo que puede bloquearse: dejarla verificada y pasarle a Gerardo el comando (o el SQL Editor); Claude verifica después con una consulta de solo lectura |
| Verificar que una migración está aplicada con `select('*', { count: 'exact', head: true })` y mirar `r.error` (Sesión 13, 0027) | Falso positivo: con `head: true` la vista inexistente no devolvió `error` en ese campo y el script dijo "aplicada" | Pedir filas reales (`select('col').limit(1)`) y exigir `data` no nulo; el error real es `PGRST205` |
| `node -e "…"` en Bash con texto que tiene comillas dobles o backticks (Sesión 15, 2026-09-30) | Bash corta el string / interpreta los backticks → "syntax error near unexpected token" y no se aplica nada | Para editar archivos con texto largo: escribir un script `.cjs` en el scratchpad y correrlo con `node archivo.cjs` (o usar Edit/Write). **Repetido 2026-10-05** (texto con backticks en `node -e`): si el texto nuevo tiene backticks → Edit, sin excepción |
| `git push` desde Claude (Sesión 12, 2026-09-28) | Bloqueado por el auto-mode ("Out-of-Place Publication": el push despliega a Vercel) | Dejar los commits hechos y verificados; Gerardo corre `git push` y Claude hace el QA en prod después. **2026-10-27: pasó** cuando Gerardo pidió `git push` explícitamente en el chat (sin pedido explícito, seguir dejándoselo a él) |
| Meter `git stash` en un comando de diagnóstico (Sesión 15, 2026-09-30) | Guardó en el stash un cambio sin commitear; se recuperó con `git stash pop` | Nunca `git stash` en comandos de QA/diagnóstico; si hace falta comparar con HEAD, usar `git diff` o `git worktree` |
| `npx prettier --write` sobre un componente (Sesión 15, 2026-09-30) | El proyecto no tiene config de Prettier: lo reformateó entero con los defaults (comillas dobles, 80 columnas) → diff de 110 líneas | No correr Prettier; indentar a mano (script `.cjs` que agregue espacios) y verificar con `git diff -w --stat` |
| Insertar texto con `s.replace(a, textoNuevo)` de JS cuando el texto trae SQL con `$$` (Sesión 15, 2026-09-30) | En el reemplazo de `String.replace`, `$$` significa "un $": la función plpgsql quedó con `as $` → syntax error 42601 | Reemplazar con `s.split(a).join(b)` (no interpreta $), o pasar una función: `s.replace(a, () => b)` |
| `sed 's/\`/`/g'` para sacar barras antes de backticks (Sesión 15, 2026-09-30) | En GNU sed/grep, barra+backtick es el ANCLA de inicio: agregó un backtick al comienzo de cada línea del archivo | Para texto con backticks o barras: Edit, o node con `split/join` sobre el texto literal |
| Un `cat > archivo` suelto sin heredoc al inicio de un comando Bash (2026-10-01) | Se queda esperando stdin: el comando se colgó 2 min y pasó a segundo plano | Escribir scripts con Write (o heredoc completo) y nunca dejar un `cat >` sin entrada. **Repetido 2026-10-05** (un `cat > x` de más ANTES del heredoc): scripts SIEMPRE con Write, nunca heredoc en Bash |
| Probar una migración en prod por la Management API dentro de `begin … rollback` (`read_only: false`), desde Claude (2026-10-28, 0047) | Bloqueado por el auto-mode ("Production Deploy"), aunque la sesión 19 sí pudo ejecutar funciones así | Dejar el script de prueba listo en `scripts/` y que Gerardo lo corra (o aplique la migración en el SQL Editor); Claude verifica después con `read_only: true` |

## 11. Dudas abiertas (de `contexto.md` §12)

- ~~Contraseña de las 4 cuentas~~ → resuelto: `demo1234`.
- ~~Plan API-Football~~ → etapa 1 usa **planes free** (API-Football free + ESPN + TheSportsDB).
- ~~Divisiones/copas exactas a seguir por país~~ → resuelto 2026-09-05 (Gerardo): México =
  Liga MX + Leagues Cup + Concachampions; Chile = liga + Copa Chile + Libertadores +
  Sudamericana; Bélgica = liga + copa belga; Arabia = Roshn Saudi League + King's Cup +
  Supercopa + AFC (no UEFA); Brasil = Serie A + Copa do Brasil + Libertadores + Sudamericana.
  Las 19 cargadas en `competencias`.
- ~~Fuente y frecuencia real de las correcciones manuales del Excel~~ → Transfermarkt,
  **semanal** (Gerardo actualiza el .xlsx; corte movible en `base_actualizada_en`).
- ~~Falta el Excel~~ → lo pasó Gerardo 2026-09-05 (`FirstUY/Datos de jugadores y clubes.xlsx`,
  fuera del repo por `.gitignore`). Hoja 1 = cumpleaños/fundaciones; hoja "Hitos" =
  estadísticas; hoja 2 = APIs candidatas.
- **Evaluación de las 7 APIs de la hoja 2** (Sesión 3): API-Football sigue siendo la
  primaria. Transfermarkt (vía `felipeall/transfermarkt-api`, self-host) es el mejor
  complemento — totales de carrera en todas las ligas (Arabia incluida) e historial de
  traspasos completo. TheSportsDB = enriquecimiento (escudos/fotos). ESPN unofficial =
  respaldo de fixtures. footballdata.io / thestatsapi / Yahoo = descartables para nuestro
  caso (poca stat por jugador en nuestras ligas). FBref = lo mejor gratis por-stat pero
  frágil (scraping, sin API) y flojo en Arabia — "para más adelante".
- ~~Con el plan free de API-Football hay que ver si alcanza~~ → **resuelto 2026-09-07 (Sesión 5)**:
  `GET /fixtures?date=` del plan free solo deja ver ~3 días alrededor de "hoy" (ver §10).
  `sync-fixtures-espn` cubre el hueco: trae la temporada doméstica completa desde ESPN (gratis).
  "Próximos partidos" en prod ya muestra hasta may-2027. `sync-partidos` (API-Football) sigue a
  cargo de copas/continentales/selección en su ventana corta + el `fixture_id` para estadísticas.
  Subir a API-Football Pro deja de ser bloqueante (pasa a "cuando la agencia confirme").
- ¿La preferencia de tema se persiste por usuario (`perfiles`) o solo en `localStorage` del dispositivo?
- Versión de Next: se usó **14.2.x** (contexto.md pide "14+"). Migrar a 15 es opción, no urgencia.

### 🎫 Pantalla Tickets + barra inferior — ✅ REVISADA E INTEGRADA a main (2026-09-29, Sesión 14) — falta `git push` + prueba en iPhone
- Plan `planeacion/plans/2026-09-29-pantalla-tickets.md`, tareas 1–5 hechas (ledger en `.superpowers/sdd/2026-09-29-pantalla-tickets/progress.md`).
- QA :3100 con los 4 usuarios OK: contadores/filtros, Pedro solo los suyos, Maxi "Ticket pendiente", Felipe "Para revisar" tras la entrega, Alexis sin pestaña y redirigido, 360–1280 px sin scroll, barra inferior no tapa la última tarjeta, ticket de QA 41a26c36 cancelado.
- Rulings: barra inferior en **≤ 960 px** (no 900: con el globito la barra de arriba desbordaba a 901–940); entre 961 y 1180 px la barra de arriba se compacta (sin nombre, buscador solo lupa) porque el avatar quedaba cortado; el chequeo por scrollWidth no sirve con `html{overflow-x:clip}` → medir el borde derecho real.
- Revisión final (subagente opus): "listo con arreglos"; se corrigieron contraste de los contadores (5.2:1), menús de arriba por encima de la barra inferior (z-index 85) y nav con desplazamiento en 961–1180 px. Menores pendientes: comentarios de app.css con "901", tope de 300 filas descarta los abiertos más viejos, mensaje vacío del CM con solo cerrados viejos, `diasHasta` duplicado, test del borde de 1 día.
- **Siguiente:** Gerardo `git push` → QA en prod → probar en iPhone. Después: tickets desde la ficha del jugador (punto 4; Aguirre cumple el 1/10).

### 🎫 Tickets desde la ficha del jugador (fecha, sin partido) — ✅ EN PRODUCCIÓN (2026-09-29, Sesión 14) — base limpia (0 tickets), lista para que la agencia pruebe tickets
- Spec/plan `2026-09-29-tickets-desde-ficha`. Migración 0028 (aplicada por Gerardo): `fecha_evento` + `motivo`, `ticket_crear_evento`, vista con `fecha_limite` por fecha y `partido_eliminado` corregido. 7 tests de base nuevos (40/40).
- Ficha (las dos): bloque "Tickets de diseño" + "Crear ticket de diseño" (próximas fechas de Contenido u "Otra fecha"). Panel del ticket: evento + "Ver jugador". Calendario general: chip del ticket en el día.
- QA :3100 con los 4 usuarios OK (Felipe crea cumpleaños de Aguirre con doble clic → 1 solo; Pedro "Otra fecha" selección; Maxi ve lucecita en ficha/pantalla/calendario y entrega; Felipe "Para revisar"; Alexis sin botón; 390 px sin scroll); tickets de QA cancelados.

### 🙈 Nahitan Nández oculto (2026-10-19) — sin borrar nada
- La agencia ya no le ofrece el servicio (pedido vía Gerardo): sacarlo de Match Day y de fechas importantes, invisible para todos. En prod: `jugadores` id `ef0b1152-…` → `activo=false`, `servicio_match_day=false`, `servicio_contenido=false` (antes los 3 en `true`). Verificado: 0 filas suyas en `agenda_anual` y `agenda_contenido`; sin tickets.
- Se conservan sus datos y el historial de `disenos_partido` (5 Match Day entregados, cuentan en el conteo de diseños).
- Para revertir: volver esas 3 columnas a `true`.

### 🎫 El Diseñador también crea tickets (2026-10-27) — ✅ EN PRODUCCIÓN (push `87f06da`, deploy Vercel OK 2026-10-27); ⏳ falta QA con usuarios
- Pedido de la agencia (vía Gerardo): que el Diseñador pueda hacer tickets. Ahora crean **Admin, CM y Diseñador**, de los dos tipos
  (de partido de Match Day desde el panel del partido, y de fecha desde la ficha del jugador). Prueba sigue sin poder.
- Migración `0045_disenador_crea_tickets.sql` (solo `create or replace`, no toca datos): `ticket_crear` y `ticket_crear_evento`
  aceptan 'Diseñador'; `ticket__mover` ('revisor'): quien creó el ticket lo cancela sea del cargo que sea (el Diseñador cancela
  los suyos, no los de otros; el Admin sigue cancelando cualquiera). Mensaje nuevo: "Solo el Administrador, el Community Manager
  o el Diseñador pueden crear tickets."
- UI: `lib/tickets/permisos.ts` (`CREADORES` + Diseñador; cancelar = Admin o creador) → el botón "Crear ticket de diseño" aparece
  solo, sin tocar los componentes. Tests: unitarios 220/220; `scripts/tickets.test.mjs` actualizado (Diseñador crea partido y
  fecha; cancela el suyo y no el ajeno) aplicando 0045 adentro del rollback — **no se pudo correr hoy** (`pg` directa: timeout,
  §10b IPv6).
- Los tickets a mano completados **cuentan en el conteo de diseños (0044)**, también los que cree el Diseñador. Para
  distinguirlos (OK de Gerardo 2026-10-27): migración `0046_conteo_quien_pidio.sql` (drop + create de `conteo_disenos`, mismo
  cuerpo + columna `pedido_por_nombre` = quien creó el ticket; null en Match Day). El detalle `/conteo/<período>` tiene la
  columna **"Lo pidió"** (y "Por" pasó a "Completó"). Si el código sube antes que la 0046, la columna muestra "—" sin romper.
  Test de base nuevo en `tickets.test.mjs` (no corrido hoy, misma causa).
- **Verificado en prod (2026-10-27)** por la Management API de Supabase (HTTPS, sin IPv6; `SUPABASE_ACCESS_TOKEN`):
  definiciones nuevas de las 4 funciones, permisos (authenticated sí, anon no, `ticket__mover` interno). Comportamiento con
  usuarios simulados en `begin … rollback` y nota en blanco: Admin, CM y Diseñador pasan el chequeo de cargo ("Escribí qué hay
  que hacer."), Prueba rebota con el mensaje nuevo (42501), partido y fecha. 0 tickets creados.
  Técnica reutilizable: `POST https://api.supabase.com/v1/projects/<ref>/database/query` con `read_only: true` para leer
  (el usuario read-only no ejecuta funciones; para probarlas, `read_only: false` dentro de `begin … rollback`).
- Push y deploy hechos (2026-10-27): Vercel `success`; smoke en prod: /login 200, /conteo y /tickets → /login sin sesión.
- Pasos de Gerardo: (1) ~~aplicar 0045 y 0046~~ hecho; (2) ~~push~~ hecho; (3) QA pendiente (Claude no tiene las
  contraseñas). Los tickets de prueba: cancelarlos, no completarlos (un completado cuenta en el conteo de pago). Pasos originales: (2) `git push`; (3) QA con Maxi: crear un ticket desde un
  partido y uno desde la ficha, cancelar uno propio; con Pedro, ver que Maxi no le cancela los suyos; en `/conteo`, la columna "Lo pidió" con el nombre correcto.

### 🎫 Tickets generales, sin jugador (2026-10-28, Sesión 20) — ✅ EN PRODUCCIÓN (push `22a3606`, Vercel `success`); ⏳ falta QA con usuarios
- Pedido de la agencia: el Diseñador hace trabajos que no son de un jugador (piezas de la agencia, eventos, sponsors…).
  Decisiones de Gerardo: **fecha de entrega obligatoria** y **asunto libre** (sin categorías).
- Migración `0047_tickets_generales.sql` (aditiva): `tickets.jugador_id` admite null solo en generales (check
  `tickets_general_con_fecha`: sin jugador ⇒ sin partido y con fecha). Reutiliza las columnas de los tickets de fecha:
  `fecha_evento` = entrega, `motivo` = asunto. `tickets_vista`: left join a jugadores, `fecha_limite` = el día de
  entrega (sin los 2 días de anticipación), columna `es_general`. `ticket_crear_general(fecha, asunto, nota)` para Admin,
  CM y Diseñador. `conteo_disenos`: los generales suman en una fila "General".
- UI: botón **"Nuevo ticket general"** arriba de /tickets (`CrearTicketGeneral.tsx`); panel: "Ticket general · entrega d/m",
  sin "Ver jugador"; calendario: chip con "General". Tipos: `jugadorId`/`jugadorNombre` nullable + `esGeneral`.
- Verificado: `scripts/probar-0047.mjs` (lo corrió Gerardo: migración + pruebas en prod dentro de un rollback) → todo OK
  (Diseñador crea, conteo "General", fecha pasada/asunto/nota vacíos rechazados, Prueba y anon 42501, check 23514, 0 restos).
  Gerardo aplicó la 0047 en el SQL Editor; Claude verificó por Management API `read_only`. Tipos regenerados (estaban
  atrasados), tsc limpio, 221/221 tests, `npm run build` OK.
- Fix: `scripts/generar-tipos.mjs` fallaba en Windows por los espacios en la ruta del proyecto (ruta entre comillas).
- Push y deploy hechos (2026-10-28): Vercel `success`; smoke en prod: /login 200, /tickets → /login sin sesión.
- Paso pendiente de Gerardo — QA: con Maxi crear un ticket general, verlo en el calendario el día de entrega
  y **cancelarlo** (no completarlo: un completado cuenta en el conteo de pago); con Pedro, ver que lo ve solo si lo creó él.

### 🔒 Aviso CRITICAL "Security Definer View" en `perfiles_publicos` (2026-10-28, Sesión 20) — ✅ 0048 aplicada y verificada en prod
- Gerardo lo vio en el Security Advisor de Supabase al cerrar. No había fuga real (solo id/nombre/cargo, solo usuarios
  activos, anon sin permisos, authenticated solo SELECT), pero la vista era SECURITY DEFINER y auto-actualizable.
- Migración `0048_perfiles_publicos_invoker.sql`: función `perfiles_publicos_filas()` (SECURITY DEFINER, search_path fijo,
  3 columnas, filtro `es_usuario_activo()`) + vista `perfiles_publicos` con `security_invoker = true` sobre la función.
  Mismo nombre y columnas: las vistas de tickets no cambian, la app no se toca.
- `scripts/probar-0048.mjs` (Gerardo, rollback en prod): antes = después (4 perfiles, mismo autor del ticket), anon 42501,
  escribir por la vista 55000, `security_invoker=true`, 0 restos. Gerardo aplicó en el SQL Editor; Claude verificó `read_only`.
- **Usuarios (2026-10-28):** 4, todos activos: felipe (Admin), maxi (Diseñador), pedro (CM), alexis (Prueba). **El perfil de
  alexis se llama "Felipe Merola"** (igual que el Admin) y alguien entró con esa cuenta el 26/10. Gerardo le consulta a
  Alexis/Felipe antes de tocarla. Opciones: desactivar (`activo=false`, reversible, recomendado) o borrar desde
  Authentication → Users (lo hace Gerardo; no tiene tickets ni historial que lo impidan).

### ⏸️ Suspender / reactivar jugadores (2026-11-06, Sesión 21) — ✅ EN PRODUCCIÓN (push `ef618ff`, Vercel `success`); Aguirre suspendido
- Pedido de la agencia: dar de baja a **Rodrigo Aguirre** con una opción reutilizable en Jugadores. Decisiones de Gerardo:
  suspenden y reactivan **Administrador y Community Manager**; **motivo obligatorio**.
- Migración `0049_suspender_jugadores.sql` (generada copiando el cuerpo de cada vista de su migración más reciente +
  filtro): suspender = `activo = false`, **los servicios no se tocan** (al reactivar vuelve igual). Columnas
  `suspendido_en / suspendido_por / motivo_suspension`; `jugador_suspender(jugador, motivo)` y `jugador_reactivar(jugador)`.
  **Blindaje:** la política `jugadores_update_manual` (0001) deja a cualquier usuario activo editar cualquier columna de
  `jugadores` (incluido Prueba); el trigger `jugadores_proteger_estado` ahora rechaza cambiar `activo` y los datos de
  suspensión salvo por esas funciones (marcan la transacción con `app.jugador_estado`) o service_role. Las demás columnas
  siguen editables como antes. **Las agendas (`agenda_anual`, `agenda_contenido`) y `proximos_partidos(_contenido)`
  ahora filtran `activo`** — antes solo miraban los servicios (por eso a Nández hubo que apagarle los dos). Nández quedó
  con motivo "La agencia ya no le ofrece el servicio." (desde 19/10).
- UI: ficha del jugador (los dos paneles) → bloque "Estado del jugador" con **"Suspender jugador"** (motivo + confirmación;
  cierra el panel). Página Jugadores → sección **"Suspendidos"** al pie (fecha, quién, motivo, servicios que recupera,
  **"Reactivar"** con confirmación). Archivos: `lib/jugadores/estado-jugador.ts`, `components/jugadores/SuspenderJugador.tsx`,
  `components/jugadores/SeccionSuspendidos.tsx`, `listarSuspendidos()` en el repositorio, estilos `.susp`.
- Verificado: `scripts/probar-0049.mjs` (Gerardo, rollback en prod): Diseñador/Prueba/anon 42501, Prueba no cambia
  `activo` directo (trigger), otras columnas OK, motivo vacío y doble suspensión rechazados; Aguirre suspendido → 0 fechas
  (antes 12) y 0 partidos (antes 54), y -4 aniversarios de Tigres (único jugador de Contenido del club); reactivado →
  todos los conteos idénticos a antes, servicios intactos. Gerardo aplicó; Claude verificó `read_only`. Tipos regenerados
  (salen las relaciones vía `perfiles_publicos`, efecto de 0048; nadie las usaba). tsc limpio, 221/221, build OK.
  QA local (`next start` :3100, usuario `gerardo`): sección Suspendidos con Nández y Reactivar; en la ficha de Aguirre el
  botón, el texto y "Suspender a Rodrigo Aguirre" deshabilitado sin motivo; cancelado (no se suspendió a nadie).
- **Usuario nuevo `gerardo`** (Administrador, "Gerardo Agustín"), creado 2026-11-06 a pedido de Gerardo para entrar sin
  tocar las cuentas existentes. La clave la tiene Gerardo (no se anota acá). `alexis`: `demo1234` ya no funciona (la
  cuenta se modificó el 5/11 9:21 sin login) — sigue el pendiente de qué hacer con esa cuenta.
- **Perfil de `alexis` renombrado** (pedido de Alexis, 2026-11-06): "Felipe Merola" → **"Alexis Agustín"** (solo el nombre;
  clave, cargo y estado sin tocar).
- ✅ **Rodrigo Aguirre suspendido** por Gerardo desde la página (2026-11-06 20:12, motivo "La agencia ya no le ofrece el
  servicio"). Verificado `read_only`: `activo=false`, servicio Contenido intacto, 0 próximos partidos. (Las agendas no se
  pueden leer con el usuario read-only: usan `fecha_agencia()`; el filtro ya se probó en el rollback de `probar-0049`.)
- Pasos originales de Gerardo: (1) `git push`; (2) en producción, ficha de **Rodrigo Aguirre → Suspender jugador** con el motivo;
  verificar que pasa a "Suspendidos" y que sus fechas ya no están en el calendario.

### 2026-11-12 — Fotos nuevas de los 9 jugadores activos

- Pedido de la agencia: reemplazar las fotos de la página Jugadores con la tanda de `Downloads/Firts_images_players` (9 .jpeg).
- Procesadas a 600×800 WebP (receta del LEEME; `sosa` y `fernandez` con recorte acercado, son planos enteros).
  Reemplazadas: pereira, sosa, mendez, amaro, fernandez. Nuevas: hernandez, martirena, silvera, romero (antes usaban la
  foto de API-Football). `nandez.webp` sin tocar (suspendido, no vino foto).
- `seed-fotos-jugadores.mjs` +4 entradas; `.gitignore` deja versionar los 4 .webp nuevos; LEEME actualizado.
- `npm run seed:fotos` corrido (prod): las 4 nuevas ya apuntan a `/jugadores/<slug>.webp` → **en prod se ven rotas/sin foto
  hasta el `git push`** (los archivos todavía no están en Vercel).
- Verificado con `browser-automation` en local (`npm run dev` :3000, login `maxi`): las 9 tarjetas muestran la foto nueva.

### 2026-11-12 — 🐞 API-Football suspendida OTRA VEZ (avisos de la campanita)

- Avisos del Administrador: "partidos de copas y selección no se actualiza desde el 10/11" y "estadísticas … desde el 09/11".
- `sincronizaciones`: estadísticas 10/11 05:00 → `HTTP 429` (límite por minuto); desde 11/11 todas las corridas de las 2 syncs
  → `{"access":"Your account is suspended…"}`. `GET /status` con la clave f8fc… = suspendida. SportMonks y ESPN siguen OK.
- **Bug encontrado (no arreglado todavía):** `sync-estadisticas` toma todos los partidos con `id_externo` sin filtrar
  `proveedor_externo = 'api-football'` → le pide a API-Football ids de ESPN (401…) y de SportMonks, que nunca devuelve; los
  reintenta todos los días (llamadas tiradas; el 429 del 10/11 fue con el id ESPN 401931258). Posible factor de la
  suspensión (hipótesis; soporte en octubre habló de IPs compartidas de Supabase).
- Pendiente decisión de Gerardo: contactar soporte + arreglar filtro / proxy IP fija / apagar las 2 syncs (Plan B).
- **Respuesta de soporte (2026-11-12):** causa = IPs compartidas de Supabase Edge Functions; solo reactivan con IP
  **dedicada** (no alcanza un proxy de IP fija compartido). **Decisión de Gerardo: Plan A = apagar API-Football.**
- **Migración `0050_apagar_api_football.sql`**: `cron.unschedule` de `sync-partidos-diario` y `sync-estadisticas-diario` +
  `avisos_sistema()` sin las 2 fuentes de api-football. Las Edge Functions y su código quedan (por si se vuelve con IP
  dedicada). No hay partidos futuros de api-football en la base (los 4 "programado" pasados son de septiembre, ya estaban).
  `test:avisos` actualizado (fuente de ejemplo → espn/partidos, + test 0050): **6/6** con 0050 aplicada en transacción.
  Manual de operación: API-Football "Apagada" y fuera la fila de su aviso. El bug del filtro de `sync-estadisticas`
  queda sin arreglar (función apagada).
- ✅ **0050 aplicada por Gerardo** (SQL Editor; una 2da corrida dio "could not find valid entry for job" = ya estaba
  aplicada, sin efecto por la transacción). Verificado read_only: quedan 3 cron (espn, sportmonks, roster) y
  `avisos_sistema()` sin api-football.
- Push de Gerardo (`c6fd2d0`); los 2 avisos ya no aparecen en la campanita (confirmado por Gerardo).

### Cierre 2026-11-12 — pendientes para la próxima sesión
- **Fuente para lo que se perdió con API-Football:** copas que ESPN no tiene (Copa y Supercopa de Bélgica, Supercopa
  saudí, Copa del Golfo, Campeonato Árabe), algunos amistosos de clubes y estadísticas por jugador de copa. Descartado
  por ahora un VPS con IP dedicada (costo + mantenimiento). Si se reactiva `sync-estadisticas`: arreglar antes el filtro
  `proveedor_externo = 'api-football'`.
- **Carpeta `escudos/` sin versionar:** decidir si va a git o al `.gitignore` (mirar antes qué contiene).
- Servidor local cerrado; repo en sync con `origin/main` salvo este registro.

### 2026-11-30 — Semis de Toluca (liguilla Liga MX) no aparecían
- Aviso de la agencia: no se veían los partidos de Toluca de esta semana. Causa: los cruces de semifinal (Toluca vs Cruz
  Azul, 1/12 y 4/12 21:00 UY) se crearon en SportMonks DESPUÉS del cron de las 03:30 UTC del 30/11 (los cuartos vs Atlas
  sí estaban). `fixtures/between/.../{teamId}` solo devuelve partidos con el equipo ya asignado → no es bug de código.
- Sync corrida a mano (POST a la función con `x-sync-secret`): `ok`, 45 registros; verificado en `proximos_partidos` y
  `agenda_anual` (las 2 semis con estadio).
- Final: entra sola si Toluca pasa (si queda afuera, SportMonks nunca lo lista en la final). Hay ~5 días entre la vuelta de
  semis y la final, así que el cron diario alcanza. Limitación conocida: hasta 1 día de atraso cuando un cruce se define de
  un día para otro.
- **Decisión de Gerardo: 2ª corrida diaria.** Migración `0051_cron_sportmonks_mediodia.sql` (job
  `sync-partidos-sportmonks-mediodia`, 15:30 UTC = 12:30 UY; la de 03:30 UTC queda igual). Manual de operación actualizado
  ("00:30 y 12:30"). ✅ **0051 aplicada por Gerardo** (jobid 77). Verificado read_only en `cron.job`: activo, `30 15 * * *`,
  apunta a `sync-partidos-sportmonks` con el secreto del Vault. Quedan 4 cron (roster, sportmonks diario, espn-uruguay,
  sportmonks mediodía). ⏳ Falta ver la 1ª corrida en `sincronizaciones` (2026-12-01 15:30 UTC).

### 2026-11-30 — Horario de las semis de Toluca mal (hora de relleno de SportMonks) → 0052
- Aviso de Gerardo: la ida es mié 2/12 20:00 MX (23:00 UY) y la vuelta sáb 5/12 21:00 MX (dom 6/12 00:00 UY); la web
  mostraba mar 1/12 y vie 4/12 21:00 UY. SportMonks tenía `2026-12-02 00:00:00` / `2026-12-05 00:00:00` (relleno, sin
  horario oficial publicado); ESPN tenía 2/12 y 5/12 con `timeValid=false`. Ninguna fuente tenía la hora oficial.
- Decisión de Gerardo: corrección a mano que la sync respete. Columna `partidos.hora_fijada_a_mano` (0052) +
  `resolverInicio()` en `_shared/sportmonks-partido.ts` (con hora a mano, la sync conserva `inicio_utc`; cuando SportMonks
  trae la misma hora, libera la marca sola). 0052 corrige las 2 semis (fixtures 19902653 / 19902651).
- Verificado: 226/226 tests (5 nuevos), tsc sin errores nuevos; 0052 probada en prod dentro de un rollback (Management
  API): ida Wed 02/12 23:00 UY, vuelta Sun 06/12 00:00 UY, agenda 2/12 y 6/12, 2 marcadas; después, la columna no existe.
- ✅ Gerardo aplicó 0052, deployó `sync-partidos-sportmonks` e hizo push (`ff72551`). Verificado `read_only`: ida Wed
  02/12 23:00 UY, vuelta Sun 06/12 00:00 UY, ambas `hora_fijada_a_mano = true`. Sync corrida a mano después (`ok`, 41
  registros): las horas NO se pisaron (`sincronizado_en` 19:47 UTC, misma hora). Cuando SportMonks publique el horario
  oficial igual, la marca pasa a `false` sola.
- Pendiente menor: `npm run tipos:db` para que `tipos-db.ts` tenga la columna (la app no la usa).

### 2026-11-30 — Manual de operación actualizado (borrador del 5/10 → 30/11)
- Agregado lo que salió después del 5/10: conteo mensual de diseños (0044/0046), el Diseñador crea tickets (0045), tickets
  generales (0047), suspender/reactivar jugadores (0049), 2ª sync de SportMonks a las 12:30 (0051), amistosos solo por ESPN.
  Tabla de cargos y "Qué pedirle a Mazdesign" al día. Ojo verificado: `tickets_vista` NO filtra `activo` → los tickets
  abiertos de un suspendido siguen en Tickets (el manual dice cancelarlos).
- PDF regenerado (Chrome headless, 7 págs.): `planeacion/instructivos/Manual-Operacion-Football-First.pdf`. El artifact
  publicado el 5/10 (https://claude.ai/artifact/98QHDgkndyanqfMaLCFnRX) sigue con la versión vieja.

### Cierre 2026-11-30 (Sesión 22) — pendientes para la próxima sesión
- Verificar la 1ª corrida de `sync-partidos-sportmonks-mediodia` (2026-12-01 15:30 UTC) en `sincronizaciones`.
- Semis de Toluca (fixtures 19902653 / 19902651): mirar si SportMonks ya trae la hora oficial (la marca
  `hora_fijada_a_mano` pasa sola a `false`). Si Toluca pasa a la final: que entre y con hora real.
- `npm run tipos:db` (falta la columna `hora_fijada_a_mano` en `lib/supabase/tipos-db.ts`; la app no la usa).
- Siguen de antes: carpeta `escudos/` (sin versionar), QA de tickets con Maxi y Pedro (0045–0047), clave de `alexis`,
  fuente para lo que se perdió con API-Football, PUNTOS DE CIERRE (recuperar contraseña, auditorías, cuenta de Prueba,
  contacto de Mazdesign en el manual).
- Repo en sync con `origin/main` salvo este cierre.
