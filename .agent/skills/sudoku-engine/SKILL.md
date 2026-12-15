---
name: sudoku-engine
description: Motor lógico puro del Sudoku aislado de la UI de Flutter, con generación verificada, 6 dificultades, notas 3x3, historial ilimitado y pistas educativas.
---

# Motor Lógico de Sudoku — Nona Sudoku

Este módulo concentra toda la lógica pura del juego en Dart, completamente desacoplada de Flutter, Drift y Supabase.

## 1. Aislamiento y Pruebas

- **Cero dependencias de UI:** El paquete/módulo del motor no debe importar `package:flutter/*`, widgets ni controladores visuales. Debe funcionar con Dart puro.
- **Cobertura con `dart-add-unit-test`:** Toda regla de generación, resolución, notas, deshacer, pistas y detección de combos/errores debe cubrirse con pruebas unitarias usando `package:test` siguiendo la skill `dart-add-unit-test`.

## 2. Generador, Solver y Modos de Juego

- **Solución única comprobada:** Todo tablero entregado al jugador debe pasar por el solver verificador garantizando **exactamente 1 solución válida** (ni cero ni múltiples soluciones).
- **6 niveles de dificultad:**
  1. `Fácil`
  2. `Medio`
  3. `Difícil`
  4. `Experto`
  5. `Maestro`
  6. `Extremo`
  - Cada nivel debe calibrarse tanto por técnicas humanas requeridas como por cantidad/distribución de pistas iniciales, evitando tableros triviales etiquetados como avanzados.
- **Modo Clásico:** Tablero generado bajo demanda según la dificultad seleccionada.
- **Desafío Diario determinístico:**
  - Generado de forma determinística a partir de la fecha calendario (`YYYY-MM-DD`) como semilla de PRNG.
  - Garantiza que todos los jugadores reciban exactamente el mismo tablero para un día dado, incluso **100% offline** sin consultar servidores.

## 3. Notas (Candidatos) e Historial Ilimitado

- **Grilla 3x3 precisa por celda:** Cada celda vacía mantiene un conjunto ordenado/posicional de candidatos del `1` al `9` representable en una subgrilla 3x3 fija (el dígito `d` siempre ocupa su posición fija correspondiente).
- **Borrado automático confiable:** Cuando la opción esté activa y se coloque un número válido en una celda, el motor elimina automáticamente ese dígito de las notas de todas las celdas hermanas en la misma fila, misma columna y mismo bloque 3x3.
- **Deshacer ilimitado (Undo Stack completo):**
  - El historial almacena snapshots o deltas reversibles completos tanto de valores colocados/borrados como de modificaciones manuales y **auto-borrados** de notas.
  - Al deshacer la colocación de un número, se deben restaurar con exactitud las notas que se eliminaron automáticamente en fila, columna y bloque por esa jugada.

## 4. Ayudas, Pistas Educativas y Feedback

- **Pistas educativas:**
  - **1 pista gratuita por partida** incluida desde el inicio.
  - Pistas adicionales desbloqueables únicamente tras completar un anuncio bonificado (salvo que la regla de UI/monetización indique lo contrario en el futuro).
  - La pista **no debe limitarse a rellenar una celda en silencio**: debe identificar la celda objetivo, el dígito y **explicar el razonamiento lógico** (por ejemplo: único candidato oculto en bloque/fila/columna, candidato único desnudo, intersección, pares, etc.) resaltando la región de soporte.
- **Detección de duplicados:** Identificación inmediata de conflictos directos en fila, columna o bloque 3x3 cuando el usuario ingresa un dígito repetido.
- **Comprobación automática de errores:** Modo configurable que valida contra la solución única al ingresar un número y marca el error si no coincide.
- **Límite opcional de 3 errores:** Regla activable desde Configuración; al alcanzar 3 errores la partida entra en estado de derrota (con opción de reiniciar o continuar según flujo de pantalla).
- **Detección de combos y mejor movimiento:**
  - Detectar cuando un movimiento completa simultáneamente una o más unidades (fila, columna, bloque 3x3 o los 9 ejemplares de un dígito) para disparar feedback de combo.
  - Evaluar el mejor movimiento lógico disponible para orientar al jugador o alimentar pistas educativas.

## 5. Motor de Progresión (EXP, Racha Diaria, Niveles, Desbloqueos e Insignias)

Toda la lógica de progresión vive también en Dart puro dentro de `domain/`, sin dependencias de UI ni almacenamiento:

- **Curva de EXP (al doble):** Subir del nivel `L` al nivel `L + 1` requiere `200 + 70 × (L - 1)` EXP.
  - EXP mínima acumulada para alcanzar el nivel `L`: `(L - 1) × 200 + 35 × (L - 1) × (L - 2)`.
- **EXP por victoria:** `Fácil` `25`, `Medio` `50`, `Difícil` `90`, `Experto` `140`, `Maestro` `200`, `Extremo` `280`.
- **Bonificaciones:**
  - **Partida perfecta** (`0` errores y `0` pistas usadas): `+35%` sobre la EXP base (redondeado al entero más cercano).
  - **Desafío diario** (completado por primera vez en esa fecha): `+40 EXP`.
- **Racha de conexión diaria (1 vez por día calendario al abrir la app):**
  - Día 1: `+15 EXP` · Día 2: `+25 EXP` · Día 3: `+35 EXP` · Día 4: `+45 EXP` · Día 5: `+60 EXP` · Día 6: `+75 EXP` · Día 7+: `+100 EXP`.
  - Idempotente en el mismo día calendario; se reinicia a Día 1 si pasa más de 1 día sin abrir la app.
- **Desbloqueo progresivo de dificultades por nivel del jugador:**
  - `Fácil`: Nivel `1`
  - `Medio`: Nivel `3`
  - `Difícil`: Nivel `6` (o ganar `1` partida sin errores en `Medio`)
  - `Experto`: Nivel `10` (o ganar `1` partida sin errores en `Medio`)
  - `Maestro`: Nivel `15` (exclusivo por nivel)
  - `Extremo`: Nivel `20` (exclusivo por nivel)
  - **Desafíos diarios:** habilitados desde Nivel `1`.
- **12 insignias oficiales (`badge_key`):** `first_win`, `daily_streak_7`, `monthly_trophy`, `hard_conqueror`, `expert_solver`, `extreme_master`, `flawless_first`, `flawless_10`, `pure_logic_notes`, `speed_easy`, `speed_medium`, `veteran_50`.
