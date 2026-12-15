---
name: flutter-offline-first
description: Arquitectura local-first con Drift (SQLite), cola de sincronización en segundo plano hacia Supabase y reglas estrictas de monetización (AdMob y Google Play Billing) para Nona Sudoku.
---

# Arquitectura Offline-First y Monetización — Nona Sudoku

## 1. Persistencia Local-First (Drift / SQLite)

- **Fuente principal de verdad:** Toda lectura y escritura de partidas en curso, preferencias, estadísticas, rachas y desafíos diarios se ejecuta primero contra **Drift (SQLite)** local. La app debe ser **100% jugable offline** de principio a fin.
- **Cola de sincronización en segundo plano (`sync_queue`):**
  - Cada mutación relevante (guardar/actualizar partida, completar partida, completar desafío diario, actualizar estadísticas) encola una operación local pendiente con `client_updated_at` e identificador idempotente.
  - La sincronización hacia `sudoku.*` en Supabase se dispara en segundo plano al recuperar conectividad, al finalizar una partida o al iniciar sesión, sin bloquear jamás la interfaz del tablero.
  - Reintentos con backoff ante fallos de red; los errores remotos nunca deben descartar progreso local.
- **Aislamiento de caché local por `user_id`:**
  - Todo registro local debe estar particionado por `user_id` (o un identificador local dedicado para el estado invitado antes de vincular).
  - Al cerrar sesión o cambiar de cuenta, limpiar o aislar la caché activa del usuario anterior para evitar mezcla de datos entre cuentas en el mismo dispositivo.
  - Al vincular una cuenta local/anónima con correo o Google, aplicar las reglas de fusión segura definidas en `sudoku-supabase-arch`.

## 2. Reglas Estrictas de Publicidad (Google AdMob)

El objetivo de producto es permitir sesiones largas sin interrupciones publicitarias en el tablero:

1. **Banner:**
   - Permitido **únicamente** en la pantalla `Inicio`.
   - **Desaparece por completo durante la partida** (prohibido mostrar banners en el tablero de juego).
2. **Intersticial:**
   - Permitido **únicamente** al iniciar una partida nueva (transición previa a entrar al tablero).
   - **Nunca** mostrar intersticiales en medio de una partida, al pausar, al usar deshacer o al terminar abruptamente un movimiento.
3. **Bonificado (Rewarded):**
   - Permitido **únicamente** cuando el jugador solicita explícitamente una **pista extra** tras haber agotado la 1 pista gratuita de la partida.

*(Si además se muestran banners propios gestionados desde `core.get_active_banner`, respetar exactamente la misma restricción: solo en pantalla `Inicio` y jamás durante la partida).*

## 3. Suscripción (Google Play Billing)

- **Planes:**
  - Mensual: `5 USD/mes`
  - Anual: `50 USD/año`
- **Estado de derechos (`entitlements`):**
  - La fuente remota autoritativa en Supabase es `subscription_tier` en `core.app_memberships` para `app_id = 'sudoku'` (junto con la verificación de compra en Google Play Billing).
  - Si `subscription_tier` es `'no_ads'` o `'premium'`, **desactivar todos los anuncios** (AdMob banner, intersticiales y flujo de anuncios) inmediatamente.
  - Mantener el último estado conocido cacheado en local (Drift/preferencias asociadas al `user_id`) para respetar la experiencia sin anuncios incluso cuando el jugador esté offline.
