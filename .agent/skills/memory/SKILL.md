---
name: memory
description: Memoria persistente de Nona Sudoku (identificadores, stack, decisiones técnicas y diagnóstico en vivo de Supabase). Leer al iniciar cada sesión y actualizar al cerrar cada funcionalidad, cambio de esquema o decisión técnica.
---

# Memoria Persistente — Nona Sudoku

> **Regla fija de sesión:** Leer este archivo al iniciar cada sesión de desarrollo y actualizarlo cada vez que se cierre una funcionalidad, un cambio de esquema en base de datos o una decisión técnica relevante.

## 1. Identificadores Oficiales

| Concepto | Valor oficial |
|---|---|
| Nombre en tienda | `Nona Sudoku` |
| Nombre en ícono | `Nona` |
| GitHub / AdMob / Firebase | `nona-sudoku` (`https://github.com/Joaco2504/nona-sudoku`) |
| Package Android | `com.nona.sudoku` |
| Proyecto Supabase | `jblsngzlpstojzwsdchb` (`db.jblsngzlpstojzwsdchb.supabase.co`, región `us-east-2`, Postgres 17) |
| Schema en Supabase | `sudoku` |
| `app_id` en `core` | `sudoku` |

## 2. Stack Tecnológico y Restricciones

- **Framework UI / App:** Flutter (Android, orientación vertical fija).
- **Persistencia local (fuente de verdad offline):** Drift (SQLite).
- **Backend / Auth / Sync:** Supabase (`jblsngzlpstojzwsdchb`, schema `sudoku` + RPCs en `core`).
- **Monetización:** Google AdMob + Google Play Billing (planes: 5 USD/mes o 50 USD/año).
- **Diseño UX/UI y Animaciones:** Skill `impeccable` (Material 3 / Android) + skill `flutter-animations`.
- **Calidad y convenciones Dart/Flutter:** Skills oficiales de Flutter y Dart instaladas en `.agents/skills/`.
- **Presupuesto en herramientas:** `0 USD` (solo herramientas y tiers gratuitos).

## 3. Estado Actual del Proyecto

- **Fase:** Capas `lib/domain/`, `lib/data/` y `lib/presentation/` completadas y pulidas con Impeccable + `flutter-animations` (diseño "Pizarra de Estudio" calibrado en jerarquía tonal, foco en 3 niveles, notas 3x3 sin colisiones y animaciones recalibradas). Listo para integración de SDKs de tienda (AdMob y Google Play Billing).
- **Artefactos creados/actualizados:**
  - `.agent/skills/memory/SKILL.md`
  - `.agent/skills/sudoku-supabase-arch/SKILL.md`
  - `.agent/skills/sudoku-engine/SKILL.md`
  - `.agent/skills/flutter-offline-first/SKILL.md`
  - `PRODUCT.md` (`init` de Impeccable)
  - `DESIGN.md` + `.impeccable/design.json` ("Pizarra de Estudio")
  - `.env.example` + `.gitignore` (`.env` / `.env.*` excluidos)
- **Capas implementadas:**
  - `lib/domain/`: motor puro de Sudoku (generador con solución única, desafío diario determinístico, notas 3×3 con auto-borrado, undo ilimitado, pistas educativas, combos) + motor de progresión (`200 + 70*(L-1)`).
  - `lib/data/`: base local Drift (`NonaDatabase`, 6 tablas aisladas por `accountScope`: `'guest'` o `user_id`), `AppPreferences`, `SupabaseEnv` vía `--dart-define`, `CoreRpcService` (throttle 15 min, precedencia de estados, `get_active_banner`, `track_ad_event`, lectura de `core.app_memberships`), `AuthService` (invitado local, correo/contraseña y Google Sign-In v7 `signInWithIdToken`), `SudokuRemoteDataSource`, `AccountMergeEngine` y `SudokuRepository` offline-first con `sync_queue`.
  - `lib/presentation/`: `AppController`, navegación declarativa con `go_router` (`StatefulShellRoute.indexedStack` para `Inicio`, `Desafíos`, `Perfil`, `Ayuda` + `/game` y `/settings` sin barra inferior), las 6 vistas pulidas siguiendo `DESIGN.md` (elevación tonal sin bordes grises repetidos, tablero 9×9 con divisores `0.75 dp`/`2 dp`, márgenes `12 dp`, `boardDigit = cellSize * 0.58`, `boardNote = cellSize * 0.25`, `w700` fijos vs `w500` usuario, foco en 3 niveles `#194D59` en oscuro, duplicados vs errores lógicos diferenciados, Notas `ON/OFF` `#8F5608` en claro, Pista badge `1` -> video, píldora de entrada interactiva, Pausa con Configuración y Reiniciar + Atrás bloqueado) y animaciones recalibradas respetando `MediaQuery.disableAnimations` (`220 ms` foco, `380 ms` 3 oscilaciones en error, `550 ms` onda con `45 ms` de stagger y escala+color, `650 ms` espera saltable antes de victoria).
- **Estado de Supabase (`jblsngzlpstojzwsdchb`):**
  - Exposed schemas confirmados en Dashboard: `public`, `core`, `sudoku`.
  - `core.apps`: fila `id = 'sudoku'` registrada (`status = 'active'`, `min_version = '1.0.0'`).
  - `sudoku.*`: 5 tablas creadas con RLS habilitado (20 políticas estrictas `auth.uid() = user_id`), 4 triggers `updated_at`, trigger `display_name -> core.profiles.full_name` y columnas `login_streak` / `last_login_date` en `sudoku.player_profiles`.
- **Pendiente para siguientes fases:** Integración nativa de AdMob SDK, Google Play Billing, Firebase/FCM y verificación visual en dispositivo/emulador Android (claro, oscuro y `font_scale 1.3`).

## 4. Diagnóstico y Estructura de Supabase (`jblsngzlpstojzwsdchb`)

Inspección realizada en vivo vía MCP de Supabase:

### 4.1 Estado general del proyecto
- **Estado:** `ACTIVE_HEALTHY`
- **Motor:** PostgreSQL `17.12.0.000` (`us-east-2`)
- **Esquemas de usuario existentes:** `auth`, `core`, `geti_panol`, `karrito`, `public`, `sudoku`, `taxiya`.

### 4.2 Esquema `core`
- **Tablas (13, todas con RLS habilitado):**
  - `core.apps` (6 filas): `geti_panol_operarios`, `geti_panol_pc`, `karrito`, `sudoku`, `taxiya_conductores`, `taxiya_pasajeros`.
  - `core.localities` (2 filas)
  - `core.profiles` (75 filas)
  - `core.app_memberships` (82 filas)
  - `core.user_activity_daily` (194 filas)
  - `core.ad_packages` (3 filas)
  - `core.advertisers` (0 filas)
  - `core.ad_campaigns` (0 filas)
  - `core.ad_campaign_targets` (0 filas)
  - `core.ad_metrics_daily` (0 filas)
  - `core.device_tokens` (28 filas)
  - `core.sync_errors` (0 filas)
  - `core.push_logs` (3 filas)
- **Registro oficial de `sudoku` en `core.apps` (aplicado):**
  - Fila insertada vía migración `register_sudoku_app_in_core`: `id = 'sudoku'`, `name = 'Nona Sudoku'`, `package_name = 'com.nona.sudoku'`, `schema_name = 'sudoku'`, `status = 'active'`, `min_version = '1.0.0'`, `maintenance_message = NULL`, `config = '{}'`.
- **RPCs obligatorios verificados (todos `SECURITY DEFINER`, ejecutables por `anon`, `authenticated` y `service_role`):**
  1. `core.record_activity(p_app_id text, p_locality_id text DEFAULT NULL, p_app_version text DEFAULT NULL) -> jsonb`:
     - Requiere `auth.uid() IS NOT NULL` (si es nulo retorna `{"ok": false, "error": "unauthenticated"}`).
     - Valida que `p_app_id` exista en `core.apps`.
     - Hace upsert en `core.profiles`, `core.app_memberships` y `core.user_activity_daily` (usando zona horaria `America/Argentina/Buenos_Aires`).
     - **Importante:** Incrementa `sessions_count` en cada llamada; **no tiene throttle en el servidor**, por lo que el throttle de 15 minutos en el cliente es obligatorio.
     - Devuelve `{ok, app_status, min_version, maintenance_message, membership_status, subscription_tier, global_status}`.
     - Nota: este RPC no evalúa `subscription_expires_at`; si se necesita validar expiración en el cliente, consultar `core.app_memberships` directamente (la política RLS permite `SELECT` propio).
  2. `core.get_active_banner(p_app_id text, p_locality_id text DEFAULT NULL, p_placement text DEFAULT 'home_banner') -> TABLE(campaign_id uuid, title text, image_url text, action_type text, action_value text, is_house_ad boolean)`:
     - Devuelve vacío automáticamente si el usuario autenticado tiene `subscription_tier IN ('no_ads', 'premium')` en `core.app_memberships` para `p_app_id`.
     - Prioriza campañas pagas activas (`is_house_ad = false`) y hace fallback a `is_house_ad = true`.
     - Actualmente hay `0` filas en `core.ad_campaigns`.
  3. `core.track_ad_event(p_campaign_id uuid, p_app_id text, p_event_type text) -> void`:
     - Acepta `'impression'` o `'click'` y acumula en `core.ad_metrics_daily` (zona horaria `America/Argentina/Buenos_Aires`).

### 4.3 Esquema `sudoku` (Tablas, RLS y Triggers Creados)
Migración aplicada: `create_sudoku_schema_tables_rls_and_triggers` (`5` tablas, `20` políticas RLS estrictas `(SELECT auth.uid()) = user_id` para `SELECT/INSERT/UPDATE/DELETE` en rol `authenticated`, `2` funciones, `5` triggers propios):
1. `sudoku.player_profiles`: `user_id` (PK, FK `auth.users(id)` `ON DELETE CASCADE`), `display_name` (check 1..60 chars no vacíos), `avatar_key`, `xp_total` (`int default 0 >= 0`), `level` (`int default 1 >= 1`), `login_streak` (`int default 0 >= 0`), `last_login_date` (`date` nullable), `preferences` (`jsonb default '{}'`), `created_at`, `updated_at`.
2. `sudoku.player_stats`: PK compuesta `(user_id, difficulty)` (`difficulty` en `easy`, `medium`, `hard`, `expert`, `master`, `extreme`), `games_started`, `games_won`, `games_lost`, `best_time_seconds`, `average_time_seconds`, `current_streak`, `best_streak`, `perfect_games`, `updated_at`.
3. `sudoku.player_badges`: PK compuesta `(user_id, badge_key)`, `progress` (`int default 0 >= 0`), `unlocked_at` (`timestamptz` nullable), `updated_at`.
4. `sudoku.saved_games`: `id` (`uuid PK default gen_random_uuid()`), `user_id`, `mode` (`classic`, `daily`), `difficulty` (6 niveles), `puzzle_grid` (len 81), `solution_grid` (len 81), `current_grid` (len 81), `notes_json` (`jsonb`), `mistakes_count`, `hints_used`, `elapsed_seconds`, `status` (`in_progress`, `won`, `lost`, `abandoned`), `client_updated_at`, `updated_at`. Índice `(user_id, status, client_updated_at DESC)`.
5. `sudoku.daily_completions`: PK compuesta `(user_id, challenge_date)`, `elapsed_seconds`, `mistakes_count`, `completed_at`.
- **Triggers en `sudoku`:**
  - `sudoku.set_updated_at()` (`BEFORE UPDATE`) en `player_profiles`, `player_stats`, `player_badges` y `saved_games`.
  - `trg_sudoku_player_profile_display_name_to_core` (`AFTER INSERT OR UPDATE OF display_name ON sudoku.player_profiles` -> `sudoku.sync_display_name_to_core_profile()`, `SECURITY DEFINER`): actualiza `core.profiles.full_name` solo si `COALESCE(current_setting('core.skip_sync', true), '') <> 'on'` y el nombre limpio no es nulo, envuelto en `BEGIN ... EXCEPTION WHEN OTHERS THEN` registrando fallos en `core.sync_errors` y retornando `NEW`.
- **Permisos de esquema y PostgREST:**
  - `postgres` y `service_role` (`USAGE, CREATE`), `authenticated` (`USAGE`), `anon` (sin `USAGE`). `pg_default_acl` otorga CRUD a `authenticated`, cubierto por RLS en las 5 tablas.
  - **Exposed schemas confirmados en Dashboard:** `public`, `core`, `sudoku`.

### 4.4 Triggers actuales en `auth.users` (NO MODIFICAR)
Existen 3 triggers activos sobre `auth.users`:
1. `trg_auth_user_to_core_profile` (`AFTER INSERT OR UPDATE OF email, phone, raw_user_meta_data` -> `core.handle_auth_user_sync()`):
   - Hace upsert en `core.profiles`. Protegido con `EXCEPTION WHEN OTHERS` (registra errores en `core.sync_errors`) y tolera `email IS NULL`.
2. `on_auth_user_created` (`AFTER INSERT` -> `karrito.handle_new_user()`):
   - Inserta `(new.id, new.email)` en `karrito.users_profile` (`ON CONFLICT DO NOTHING`).
   - `karrito.users_profile.email` admite `NULL` y no tiene restricción `UNIQUE`, por lo que los usuarios anónimos (`email IS NULL`) **no rompen** el alta en `auth.users`.
   - **Decisión arquitectónica aplicada:** Para evitar este efecto colateral de `karrito.users_profile` y `core.handle_karrito_profile_sync()`, los jugadores sin cuenta (invitados) juegan **100% offline en Drift local sin crear sesión anónima en `auth.users`**. Solo se crea/inicia sesión en `auth.users` cuando el jugador vincula o inicia sesión con Google o correo/contraseña.
3. `on_auth_user_updated` (`AFTER UPDATE OF email` -> `karrito.handle_user_email_update()`):
   - Actualiza `karrito.users_profile.email` cuando cambia el email del usuario. Compatible con flujos de vinculación de cuenta.

## 5. Esquema de Progresión: EXP, Racha Diaria, Niveles, Desbloqueos y 12 Insignias

### 5.1 Puntos de Experiencia (EXP)
- **EXP base por partida ganada:**
  - `easy` (`Fácil`): `25 EXP`
  - `medium` (`Medio`): `50 EXP`
  - `hard` (`Difícil`): `90 EXP`
  - `expert` (`Experto`): `140 EXP`
  - `master` (`Maestro`): `200 EXP`
  - `extreme` (`Extremo`): `280 EXP`
- **Bonificadores acumulables:**
  - **Partida perfecta** (`0` errores y `0` pistas usadas): `+35%` sobre la EXP base (redondeado al entero más cercano).
  - **Desafío diario** (1ª vez por fecha): `+40 EXP` fijos.
- **Racha de conexión diaria (1 vez por día calendario al abrir la app):**
  - Día 1: `+15 EXP` · Día 2: `+25 EXP` · Día 3: `+35 EXP` · Día 4: `+45 EXP` · Día 5: `+60 EXP` · Día 6: `+75 EXP` · Día 7+: `+100 EXP`.
  - Idempotente en el mismo día calendario; se reinicia a Día 1 si pasa más de 1 día sin abrir la app.

### 5.2 Curva de Niveles, Desbloqueo Progresivo y Títulos
- **Curva de EXP (al doble) — Costo para subir de nivel `L` a `L + 1`:** `200 + 70 × (L - 1)` EXP.
- **EXP mínima acumulada para alcanzar nivel `L`:** `(L - 1) × 200 + 35 × (L - 1) × (L - 2)`.
  - Referencia rápida: Nv. 1 = `0`, Nv. 2 = `200`, Nv. 3 = `470`, Nv. 6 = `1.700`, Nv. 10 = `4.320`, Nv. 15 = `9.170`, Nv. 20 = `15.770`.
- **Desbloqueo progresivo de dificultades por nivel:**
  - `Fácil`: Nivel `1` · `Medio`: Nivel `3` · `Difícil`: Nivel `6` · `Experto`: Nivel `10` · `Maestro`: Nivel `15` · `Extremo`: Nivel `20`.
  - **Vía rápida de maestría:** ganar `1` partida sin errores (`0` fallos) en `Medio` desbloquea hasta `Experto` (`Difícil` y `Experto`), manteniendo el bloqueo estricto por nivel para `Maestro` (`Nv. 15`) y `Extremo` (`Nv. 20`).
  - En el selector de nueva partida todas las tarjetas (incluso bloqueadas) muestran su EXP base; las bloqueadas muestran candado y nivel requerido, y la cabecera incluye barra de progreso hacia el siguiente nivel.
  - **Desafíos diarios:** habilitados desde Nivel `1`.
- **Rangos visuales en Perfil:**
  - Nv. 1–4: *Aprendiz* · Nv. 5–9: *Deductivo* · Nv. 10–14: *Estratega* · Nv. 15–24: *Analista* · Nv. 25–39: *Maestro* · Nv. 40+: *Gran Maestro Nona*.

### 5.3 Las 12 Insignias Oficiales (`sudoku.player_badges.badge_key`)
Enfoque mix equilibrado (constancia, maestría, precisión y velocidad):
1. `first_win` — **Primer Paso:** Completar 1 partida (meta: `1`).
2. `daily_streak_7` — **Semana Constante:** Racha de 7 desafíos diarios consecutivos (meta: `7`).
3. `monthly_trophy` — **Trofeo Mensual:** Completar todos los días de un mes calendario (meta: días del mes).
4. `hard_conqueror` — **Mente Templar:** Ganar 10 partidas en `Difícil` o superior (meta: `10`).
5. `expert_solver` — **Lógica Fina:** Ganar 5 partidas en `Experto` o superior (meta: `5`).
6. `extreme_master` — **Cima Nona:** Ganar 1 partida en `Extremo` (meta: `1`).
7. `flawless_first` — **Sin Mancha:** Ganar 1 partida con `0` errores y `0` pistas (meta: `1`).
8. `flawless_10` — **Pulso Firme:** Ganar 10 partidas perfectas (meta: `10`).
9. `pure_logic_notes` — **Cuaderno Limpio:** Ganar 5 partidas en `Medio` o superior sin usar pistas (meta: `5`).
10. `speed_easy` — **Lectura Rápida:** Ganar `Fácil` en menos de `3:00` (`180 s`) (meta: `1`).
11. `speed_medium` — **Ritmo Ágil:** Ganar `Medio` en menos de `6:00` (`360 s`) (meta: `1`).
12. `veteran_50` — **Veterano del 9×9:** Alcanzar 50 victorias totales (meta: `50`).

## 6. Sistema Visual Fijado (`DESIGN.md` — "Pizarra de Estudio", `seed:d4b5176aaeae097d`)

*Estado: Dirección **"Pizarra de Estudio"** confirmada por el usuario y fijada en `DESIGN.md` + `.impeccable/design.json`.*

- **Dirección recomendada (asignada):** **Pizarra de Estudio** (Material 3 Android vertical; superficies minerales *Caliza* en claro y *Pizarra Nocturna* en oscuro, acento primario índigo-petróleo y ocre-ámbar reservado para Modo Notas activo, pistas educativas y trofeos).
- **Alternativa competitiva:** **Atlas Nocturno** (`notation-diagram-systems-star-atlas`).
- **Salida estándar:** **Estándar Material Limpio**.
- **Tipografía:** `Roboto` para navegación, títulos y controles Material 3 + `Atkinson Hyperlegible` con `tabular-nums` para dígitos del tablero, notas 3×3, cronómetro, contadores y tablas de estadísticas.
- **Decisiones clave de interacción (6 vistas):**
  1. **Inicio:** Navegación inferior de 4 destinos (`Inicio`, `Desafíos`, `Perfil`, `Ayuda`), acceso superior a `Configuración`, focos principales despejados (**Desafío diario** y **Continuar / Nueva partida** con jerarquía tonal y sin bordes repetidos), selector de 6 dificultades con barra de progreso en cabecera y EXP base visible en todas las tarjetas, franja compacta de una sola línea para "Quitar anuncios" y slot de banner fijo inferior que **desaparece por completo durante la partida**.
  2. **Tablero 9×9:** Viewport completo sin scroll ni bottom nav/banner; barra superior mínima despejada (Volver, dificultad, errores `x/3` opcional, cronómetro y Pausa — con **Configuración** y **Reiniciar partida** dentro del diálogo de Pausa y botón Atrás bloqueado al pausar); grilla 9×9 con márgenes `12 dp`, líneas `2 dp` de bloque y `0.75 dp` internas, `boardDigit = cellSize * 0.58` (`w700` fijos / `w500` jugador) y `boardNote = cellSize * 0.25`; **Foco en 3 niveles** (`220 ms`, oscuro `#194D59`), distinción visual entre duplicados directos y error lógico (marcador sutil superior derecho), sacudida de `380 ms` (3 oscilaciones), onda escalonada de `550 ms` (`45 ms`/celda con escala+color) y espera de `650 ms` saltable al ganar; notas en subgrilla 3×3 estricta sin colisiones; píldora interactiva `Entrada: Celda primero / Dígito primero` sincronizada con Configuración; barra de herramientas con **Deshacer**, **Borrar**, **Notas** (`ON/OFF` ámbar `#8F5608` en claro) y **Pista** (badge `1` -> ícono de video); teclado numérico `1–9` `5+4` (`≥48×52 dp`) con contador restante.
  3. **Desafíos diarios:** Tarjeta de Trofeo mensual (3 estados: pendiente, en progreso, trofeo dorado) + calendario mensual navegable con estado por día y botón de jugar/reanudar.
  4. **Perfil:** Tarjeta de estado de cuenta (Invitado local offline vs Google/Correo sincronizado), barra de nivel y EXP, estadísticas tabulares por las 6 dificultades, grilla de 12 insignias con padding inferior amplio para evitar recorte por `NavigationBar`, detalle de criterio de desbloqueo al tocar cada insignia y nota de juego 100% offline.
  5. **Ayuda (`?`):** Guía visual corta de reglas, notas 3×3, explicación de pistas educativas, combos (`Cerrar una fila, columna, bloque o los 9 dígitos de un número dispara un pulso visual`) y desbloqueos.
  6. **Configuración:** Pantalla agrupada en 3 categorías (`Visual y audio`, `Asistencia en tablero`, `Reglas y notas`) + sección inferior de suscripción y privacidad offline.

## 7. Registro de Decisiones Técnicas

| Fecha | Decisión | Contexto / Impacto |
|---|---|---|
| 2026-12-15 | Inicialización de skills del proyecto, `PRODUCT.md` y diagnóstico inicial de Supabase | Verificada arquitectura compartida `core` y ausencia de fila `sudoku` en `core.apps`. Sin tablas ni código Flutter generado aún. |
| 2026-12-15 | Invitados 100% locales en Drift sin sesión anónima en `auth.users` | Evita disparar `on_auth_user_created` hacia `karrito.users_profile` hasta que el jugador vincule o inicie sesión con Google/correo. |
| 2026-12-15 | Registro `sudoku` en `core.apps` + creación de 5 tablas en `sudoku.*`, RLS y trigger `display_name` | Migraciones `register_sudoku_app_in_core` y `create_sudoku_schema_tables_rls_and_triggers` aplicadas y verificadas en `jblsngzlpstojzwsdchb`. |
| 2026-12-15 | Definición de EXP, niveles, 12 insignias (mix equilibrado) y propuesta `shape` (`Pizarra de Estudio`) | Confirmado entrada Celda primero (+ Dígito primero opcional) y teclado `5+4` ≥48 dp; pendiente confirmación de usuario para fijar `DESIGN.md`. |
| 2026-12-15 | Confirmación de *Pizarra de Estudio*, curva de EXP al doble (`200 + 70*(L-1)`), racha de login diaria y desbloqueo de dificultades | Migración `add_login_streak_to_player_profiles` aplicada, Exposed Schemas (`public, core, sudoku`) confirmados, `DESIGN.md` fijado, proyecto Flutter creado (`com.nona.sudoku`) y motor puro en `lib/domain/` verificado con pruebas unitarias. |
| 2026-12-15 | Capa `lib/data/` offline-first (Drift + Supabase + Auth + Merge + Core RPCs) | `NonaDatabase` aislada por `accountScope` (`guest` vs `user_id`), `sync_queue` idempotente, `CoreRpcService` con throttle 15m, `AuthService` (Google `google_sign_in` v7 + email + invitado local) y `AccountMergeEngine`. Verificado con `dart analyze --fatal-infos` y 26/26 pruebas en `flutter test`. |
| 2026-12-15 | Cableado completo, navegación `go_router`, 6 vistas "Pizarra de Estudio", animaciones y primer push a GitHub | Registrado `flutter-animations` y remoto `https://github.com/Joaco2504/nona-sudoku`. Implementadas 6 vistas, animaciones respetando `disableAnimations`, `dart analyze --fatal-infos` limpio y 28/28 pruebas aprobadas. |
| 2026-12-15 | Pulido visual Impeccable, desbloqueo `Medio` sin errores -> `Experto` y recalibración de animaciones | Jerarquía tonal sin bordes repetidos, tablero `0.75/2 dp` con foco 3 niveles (`#194D59` oscuro), duplicados vs marcador de error lógico, `ON/OFF` ámbar `#8F5608`, píldora de entrada interactiva, Pausa con Configuración/Reiniciar/Atrás bloqueado, y tiempos recalibrados (`220/380/550/650 ms`). |
