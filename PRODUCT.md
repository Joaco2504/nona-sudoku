# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Stack

Flutter (Android en orientación vertical fija), Drift (SQLite) para persistencia local-first, Supabase (proyecto `jblsngzlpstojzwsdchb`, schema `sudoku` y RPCs en `core`), Google AdMob, Google Play Billing, Material 3 / Android vía Impeccable, y skills oficiales de Flutter y Dart. Presupuesto de herramientas: `0 USD`.

## Users

Jugadores de Sudoku en teléfonos Android que buscan sesiones largas y concentradas, sin interrupciones publicitarias en medio del tablero ni menús saturados.

## Product Purpose

**Nona Sudoku** es una aplicación de Sudoku para Android en formato vertical fijo con una estructura clara de 4 pestañas principales (`Inicio`, `Desafíos diarios`, `Perfil`, `Ayuda`) y acceso superior a `Configuración` organizada en tres categorías (`Visual y audio`, `Asistencia en tablero`, `Reglas y notas`). Permite jugar partidas clásicas y desafíos diarios 100% offline con respaldo y sincronización silenciosa hacia Supabase.

## Positioning

Un Sudoku diseñado para sesiones prolongadas sin fricción ni ruido visual: cero banners publicitarios durante la partida, estética propia alejada de clones genéricos, notas 3x3 legibles con deshacer ilimitado, una pista educativa gratuita por partida que explica el movimiento lógico, 6 niveles de dificultad, desafíos diarios determinísticos por fecha y funcionamiento local-first real.

## Operating Context

- Uso en teléfonos Android en orientación vertical fija durante sesiones largas o frecuentes, con conectividad intermitente o totalmente offline.
- Persistencia principal local en Drift (SQLite) con cola de sincronización en segundo plano hacia `sudoku.*` y aislamiento de caché por `user_id`.
- Identidad silenciosa/anónima o local desde el primer uso, con opción de vincular o iniciar sesión mediante correo/contraseña o Google y fusión segura de progreso (`GREATEST` en rachas/victorias, `LEAST` en mejores tiempos, unión en `daily_completions` y más reciente por `client_updated_at` en `saved_games`).
- Monetización no intrusiva: banner únicamente en `Inicio` (desaparece durante la partida), intersticial únicamente al iniciar partida nueva, bonificado únicamente al pedir una pista extra tras agotar la gratuita; suscripción sin anuncios de `5 USD/mes` o `50 USD/año` vía Google Play Billing (`no_ads` / `premium` en `core.app_memberships`).

## Capabilities and Constraints

### Confirmado
- **Modos y dificultad:** 6 niveles de dificultad (`Fácil`, `Medio`, `Difícil`, `Experto`, `Maestro`, `Extremo`), modo clásico y desafío diario determinístico por fecha, todos con solución única comprobada.
- **Notas y edición:** Grilla de notas 3x3 por celda con borrado automático en fila/columna/bloque al colocar un número válido y deshacer ilimitado con historial completo de números y notas.
- **Ayudas y reglas:** 1 pista educativa gratuita por partida (explica el movimiento) + pistas extra con anuncio bonificado; detección de duplicados, comprobación automática de errores, límite opcional de 3 errores, detección de combos y mejor movimiento.
- **Navegación y ajustes:** 4 pestañas (`Inicio`, `Desafíos diarios`, `Perfil`, `Ayuda`) + `Configuración` superior agrupada en `Visual y audio`, `Asistencia en tablero` y `Reglas y notas`.
- **Restricciones duras:** Formato vertical fijo en Android, modo claro y oscuro, notas 3x3 legibles, cero banners durante la partida, presupuesto `0 USD` en herramientas, uso exclusivo de clave `anon` en el cliente y RLS `auth.uid() = user_id` en `sudoku.*`.

### Decisiones abiertas (pendientes de definir)
- Idiomas adicionales al español aún sin definir.
- Dirección estética y tokens visuales concretos diferidos a la fase de diseño (`DESIGN.md` / `new-work`).
- Flujos específicos de exportación o eliminación manual de cuenta aún sin definir.

## Brand Commitments

- **Nombre en tienda:** `Nona Sudoku`
- **Nombre en ícono:** `Nona`
- **Paquete Android:** `com.nona.sudoku`
- **Identificador técnico (GitHub / AdMob / Firebase):** `nona-sudoku`
- **Compromiso de identidad:** Estética propia alejada de clones genéricos, con soporte de modo claro y oscuro (paleta y tipografía por definir en `DESIGN.md`).

## Evidence on Hand

- Proyecto greenfield en `c:\Users\emili\Documents\Sudoku`: no existe código Flutter ni `DESIGN.md` todavía.
- Backend Supabase activo (`jblsngzlpstojzwsdchb`) con esquema compartido `core` operativo y esquema `sudoku` creado (actualmente vacío, sin tablas).
- No existen reseñas, métricas de usuarios ni testimonios publicados aún (no fabricar).

## Product Principles

1. **Foco absoluto en el tablero:** Durante la partida desaparece todo banner o elemento distractor para proteger la concentración en sesiones largas.
2. **Local-first real:** Toda partida, nota, racha y desafío diario funciona al 100% offline en Drift; la red sincroniza en segundo plano sin bloquear al jugador.
3. **Claridad estructural sin menús saturados:** 4 pestañas directas y configuración categorizada para que cada ajuste sea predecible.
4. **Ayuda que enseña, no que resuelve a ciegas:** La pista gratuita explica el razonamiento del movimiento y el feedback (duplicados, errores, combos) acompaña sin invadir.
5. **Monetización respetuosa y predecible:** Publicidad acotada a momentos naturales fuera del tablero activo y suscripción clara para eliminar anuncios.

## Accessibility & Inclusion

- **Confirmado:** Soporte para modo claro y modo oscuro, y prioridad explícita en la legibilidad de la grilla de notas 3x3 en formato vertical Android.
- **Pendiente de definir:** Criterios formales de accesibilidad para lectores de pantalla (TalkBack), escalado dinámico de fuente del sistema y variantes de contraste para daltonismo.
