---
name: sudoku-supabase-arch
description: Reglas de base de datos, autenticación, RLS, RPCs de core y sincronización con Supabase para Nona Sudoku (jblsngzlpstojzwsdchb).
---

# Arquitectura Supabase — Nona Sudoku

Proyecto Supabase oficial: `jblsngzlpstojzwsdchb` (`us-east-2`, Postgres 17).  
Identificador de aplicación: `app_id = 'sudoku'`, esquema propio: `sudoku`.

## 1. Separación de Esquemas

- **`auth`**: Identidad y sesiones gestionadas por Supabase Auth (`auth.users`).
- **`core`**: Administración multi-app compartida (perfiles globales, membresías por app, versiones mínimas, mantenimiento, campañas publicitarias internas, métricas diarias).
- **`sudoku`**: Dominio exclusivo de Nona Sudoku (progreso, estadísticas, partidas guardadas, completados diarios).

## 2. Reglas Fijas de Seguridad y Diseño

1. **Clave en el cliente:** Usar siempre la clave pública (`anon`) en la app Flutter. Jamás incluir ni utilizar `service_role` en el cliente.
2. **Prohibido escribir directo en `core`:** El cliente nunca debe hacer `INSERT`, `UPDATE` o `DELETE` directos sobre tablas administrativas de `core` (`core.apps`, `core.app_memberships`, `core.user_activity_daily`, `core.ad_metrics_daily`, etc.). Toda interacción de escritura con `core` se hace exclusivamente mediante los RPCs autorizados.
3. **No tocar triggers ni objetos de otras apps:** Prohibido modificar los triggers actuales en `auth.users` (`trg_auth_user_to_core_profile`, `on_auth_user_created`, `on_auth_user_updated`) o funciones/tablas de `karrito`, `taxiya` y `geti_panol`.
4. **RLS obligatorio en `sudoku.*`:** Todas las tablas del esquema `sudoku` deben tener `ENABLE ROW LEVEL SECURITY` y políticas estrictas basadas en `auth.uid() = user_id` (`SELECT`, `INSERT`, `UPDATE`, `DELETE` según corresponda).
   - *Nota técnica:* El esquema `sudoku` tiene `pg_default_acl` que otorga `SELECT, INSERT, UPDATE, DELETE` a `authenticated` automáticamente al crear tablas como `postgres`. Por eso RLS y las políticas deben incluirse siempre en la misma migración de creación de tabla.
5. **Sin duplicación administrativa:** No duplicar en `sudoku.*` columnas que pertenecen a `core` (`email`, `full_name`, `avatar_url`, `global_status`, `subscription_tier`, `subscription_expires_at`, `role`, `status`).

## 3. RPCs Obligatorios de `core`

Todos los RPCs de `core` están definidos como `SECURITY DEFINER` y son ejecutables por `anon`, `authenticated` y `service_role`:

### `core.record_activity(p_app_id text, p_locality_id text DEFAULT NULL, p_app_version text DEFAULT NULL) -> jsonb`
- **Propósito:** Registrar actividad de sesión del usuario autenticado y obtener el estado operativo de la app y del usuario.
- **Throttle obligatorio en cliente (15 minutos):** El servidor **no** implementa throttle para `record_activity` (cada llamada incrementa `sessions_count` en `core.user_activity_daily`). El cliente debe guardar la marca de tiempo del último envío exitoso y esperar al menos 15 minutos antes de volver a invocarlo, salvo cambios explícitos de sesión/cuenta.
- **Evaluación de respuesta:**
  - `app_status`: evaluar si es `'active'`, `'maintenance'` (mostrar `maintenance_message`) o `'disabled'`.
  - `min_version`: comparar con la versión instalada en Android; si es inferior, exigir o sugerir actualización.
  - `global_status`: si es `'banned'` en `core.profiles`, restringir acceso remoto.
  - `membership_status`: si es `'suspended'` o `'pending_verification'`, aplicar estado correspondiente.
  - `subscription_tier`: `'free'`, `'no_ads'` o `'premium'` (determina si se desactivan anuncios). Si se requiere validar `subscription_expires_at`, consultar `core.app_memberships` (RLS permite `SELECT` propio cuando `user_id = auth.uid()`).
- **Tolerancia a offline:** Si no hay red, timeout o error transitorio, la partida local continúa normalmente sin bloquear al jugador ni mostrar errores intrusivos.

### `core.get_active_banner(p_app_id text, p_locality_id text DEFAULT NULL, p_placement text DEFAULT 'home_banner') -> TABLE(...)`
- **Retorno:** `(campaign_id uuid, title text, image_url text, action_type text, action_value text, is_house_ad boolean)`.
- **Regla de suscripción:** Si el usuario autenticado tiene `subscription_tier IN ('no_ads', 'premium')` en `core.app_memberships` para `'sudoku'`, la función retorna vacío automáticamente.
- **Prioridad:** Campañas pagas activas primero; fallback a `is_house_ad = true`.

### `core.track_ad_event(p_campaign_id uuid, p_app_id text, p_event_type text) -> void`
- **Eventos válidos:** `'impression'` o `'click'`.
- **Uso:** Registrar impresiones y clics únicamente de banners propios servidos por `core.get_active_banner` con `p_app_id = 'sudoku'`.

## 4. Autenticación y Fusión Segura de Progreso

### Modos de identidad soportados
1. **Invitado local (100% offline en Drift, sin `auth.users`):** El jugador puede jugar inmediatamente sin pantalla de login obligatoria.
   - *Decisión arquitectónica fija:* Para evitar el efecto colateral del trigger existente `on_auth_user_created` sobre `karrito.users_profile` (que crearía membresías/actividad para `karrito` y asignaría `default_locality_id = 'andalgala'`), los jugadores sin cuenta (invitados) juegan **100% offline en Drift local sin crear sesión anónima en `auth.users`**.
2. **Vinculación o inicio de sesión explícito (Google o correo y contraseña):**
   - Solo se crea o inicia sesión en `auth.users` cuando el jugador decide voluntariamente vincular o iniciar sesión con **Google** o con **correo y contraseña**.
   - En ese momento se sube y fusiona su progreso local contra las tablas `sudoku.*` aplicando las reglas determinísticas descritas abajo.

### Reglas de fusión determinística al vincular o cambiar de cuenta
Cuando exista progreso local (invitado) y progreso remoto en la cuenta destino, fusionar sin pérdida de avances:
- **Rachas y victorias totales:** `GREATEST(local, remoto)`.
- **Mejores tiempos por dificultad:** `LEAST(local, remoto)` (ignorando valores `NULL` o `<= 0`).
- **`daily_completions`:** Unión de fechas completadas (`UNION` sin duplicados; conservar el mejor tiempo/estado por fecha).
- **`saved_games`:** Conservar la versión más reciente comparando `client_updated_at`.

## 5. Checklist Previo a Conectar la App

- [x] Insertar el registro oficial `id = 'sudoku'` en `core.apps` (`name = 'Nona Sudoku'`, `package_name = 'com.nona.sudoku'`, `schema_name = 'sudoku'`, `status = 'active'`, `min_version = '1.0.0'`).
- [x] Crear migración de tablas en `sudoku.*` (`player_profiles`, `player_stats`, `player_badges`, `saved_games`, `daily_completions`) con `ENABLE ROW LEVEL SECURITY`, políticas `auth.uid() = user_id` y trigger `trg_sudoku_player_profile_display_name_to_core`.
- [x] Verificar en Supabase Dashboard (`Settings -> API -> Exposed schemas`) que `public`, `core` y `sudoku` estén expuestos en PostgREST.
