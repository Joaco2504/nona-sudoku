---
name: Nona Sudoku
description: Pizarra de Estudio — Sudoku vertical para Android en Material 3 con alto contraste sostenido, notas 3x3 legibles y cero interrupciones durante la partida.
colors:
  caliza-ground: "#EFF2F1"
  caliza-container-low: "#E4E9E7"
  caliza-container-high: "#D3DCDA"
  caliza-ink: "#171E21"
  caliza-ink-muted: "#4B585E"
  caliza-grid-hairline: "#C6D0CE"
  caliza-grid-block: "#314147"
  pizarra-ground: "#111618"
  pizarra-container-low: "#192125"
  pizarra-container-high: "#243035"
  pizarra-chalk: "#E8EFEF"
  pizarra-chalk-muted: "#9BA9AE"
  pizarra-grid-hairline: "#2E3B40"
  pizarra-grid-block: "#7D9299"
  indigo-petroleo: "#1F5E6B"
  indigo-petroleo-container: "#CBE6EC"
  indigo-petroleo-selected: "#AAD6E0"
  indigo-petroleo-dark: "#68C3D4"
  indigo-petroleo-container-dark: "#133640"
  indigo-petroleo-selected-dark: "#194D59"
  ocre-ambar: "#C47A16"
  ocre-ambar-text: "#8F5608"
  ocre-ambar-container: "#FCE7C2"
  ocre-ambar-dark: "#F0B44C"
  ocre-ambar-container-dark: "#463110"
  error-light: "#B9382C"
  error-container-light: "#FADBD7"
  error-dark: "#F28B82"
  error-container-dark: "#4D1F1B"
  success-light: "#2A7A58"
  success-dark: "#6FD1A3"
  locked-surface-light: "#E4E8E7"
  locked-content-light: "#6F7C82"
  locked-surface-dark: "#1A2225"
  locked-content-dark: "#68767C"
typography:
  display:
    fontFamily: "Roboto, sans-serif"
    fontSize: "2.0rem"
    fontWeight: 500
    lineHeight: 1.2
    letterSpacing: "0em"
  headline:
    fontFamily: "Roboto, sans-serif"
    fontSize: "1.375rem"
    fontWeight: 600
    lineHeight: 1.27
    letterSpacing: "0em"
  title:
    fontFamily: "Roboto, sans-serif"
    fontSize: "1.0rem"
    fontWeight: 600
    lineHeight: 1.35
    letterSpacing: "0.01em"
  body:
    fontFamily: "Roboto, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.43
    letterSpacing: "0.015em"
  label:
    fontFamily: "Roboto, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 600
    lineHeight: 1.33
    letterSpacing: "0.03em"
  board-digit:
    fontFamily: "AtkinsonHyperlegible, sans-serif"
    fontSize: "1.375rem"
    fontWeight: 700
    lineHeight: 1.1
    fontFeature: "tnum"
  board-note:
    fontFamily: "AtkinsonHyperlegible, sans-serif"
    fontSize: "0.625rem"
    fontWeight: 700
    lineHeight: 1.0
    fontFeature: "tnum"
rounded:
  frame: "4px"
  key: "8px"
  card: "12px"
  sheet: "16px"
  pill: "999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
components:
  keypad-digit-btn:
    backgroundColor: "{colors.caliza-container-low}"
    textColor: "{colors.caliza-ink}"
    typography: "{typography.board-digit}"
    rounded: "{rounded.key}"
    height: "56px"
  notes-toggle-active:
    backgroundColor: "{colors.ocre-ambar-container}"
    textColor: "{colors.ocre-ambar-text}"
    typography: "{typography.label}"
    rounded: "{rounded.pill}"
    padding: "8px 16px"
  difficulty-card-locked:
    backgroundColor: "{colors.locked-surface-light}"
    textColor: "{colors.locked-content-light}"
    typography: "{typography.title}"
    rounded: "{rounded.card}"
    padding: "12px 16px"
---

# Design System: Nona Sudoku

## Overview
**Creative North Star: "Pizarra de Estudio"**

Nona Sudoku está diseñada para sesiones largas y concentradas en teléfonos Android en orientación vertical fija, evitando la fatiga visual de los blancos puros quemados y la saturación de los negros OLED absolutos. El sistema visual toma su disciplina de una pizarra mineral de estudio: superficie **Caliza** en modo claro y **Pizarra Nocturna** en modo oscuro, con líneas estructurales nítidas de `0.75 dp` (internas) y `2 dp` (bloques 3×3), márgenes laterales del tablero de `12 dp` y una jerarquía cromática estricta donde el color trabaja únicamente para orientar la lógica.

Se rechazan explícitamente los clones genéricos con adornos plásticos, sombras pesadas, gradientes decorativos, tipografías ornamentales sobre números y cualquier banner o distracción dentro del tablero activo. Cada pantalla obedece a Material 3 nativo para Android con áreas táctiles cómodas (`≥48×48 dp`) y lectura tabular sin saltos de ancho.

**Key Characteristics:**
- Superficies minerales mates (*Caliza* en claro, *Pizarra Nocturna* en oscuro) calibradas para sesiones prolongadas.
- Dos voces tipográficas claras: `Roboto` para controles y navegación Material 3, y `Atkinson Hyperlegible` con `tabular-nums` (`tnum`) para todo dato numérico del tablero, notas 3×3, cronómetro y estadísticas.
- Separación cromática binaria entre entrada normal (**Índigo-Petróleo**) y Modo Notas / pistas educativas / trofeos (**Ocre-Ámbar**).
- Presupuesto de alto completo sin scroll ni banners durante la partida (teclado numérico `5+4` y barra de herramientas inline).

## Colors
La paleta sigue el esquema de roles Material 3 (`primary`, `tertiary`, `surface`, `surfaceContainer`, `outline`, `error`) adaptado a dos temas de primera clase: *Caliza* (claro) y *Pizarra Nocturna* (oscuro).

### Primary (3 niveles de foco diferenciados)
- **Índigo-Petróleo Claro** (`#1F5E6B`): Acción principal, dígitos ingresados por el jugador, borde de celda seleccionada y pestaña activa.
- **Foco en 3 niveles (Claro):** cruce fila/columna/bloque suave (`#E5ECEA`), dígitos iguales en relleno intermedio (`#CDE3E9`) y celda seleccionada con mayor contraste (`#AAD6E0` + borde `2 dp` `#1F5E6B`).
- **Índigo-Petróleo Oscuro** (`#68C3D4`): Equivalente de alta legibilidad sobre *Pizarra Nocturna* para dígitos de usuario, borde de celda activa y acciones primarias.
- **Foco en 3 niveles (Oscuro):** cruce suave (`#192226`), dígitos iguales (`#133640`) y celda seleccionada elevada a `#194D59` (+ borde `2 dp` `#68C3D4`).

### Tertiary (Exclusivo para Notas, Pistas Educativas y Trofeos)
- **Ocre-Ámbar Claro / Texto Contraste** (`#C47A16` / `#8F5608`): Borde e íconos de **Modo Notas** (`#C47A16`), y texto de alta legibilidad `#8F5608` sobre `#FCE7C2` para insignias `ON/OFF`, píldora de notas, pistas educativas y trofeos en modo claro.
- **Contenedor Ocre-Ámbar Claro** (`#FCE7C2`): Fondo de la píldora/botón activo de Notas y de la **Tarjeta de Lógica** inline de pista educativa.
- **Ocre-Ámbar Oscuro** (`#F0B44C`): Equivalente ámbar de alto contraste en modo oscuro para Modo Notas, pistas y logros.
- **Contenedor Ocre-Ámbar Oscuro** (`#463110`): Fondo cálido contenido para estado activo de Notas y tarjeta de pista educativa en modo oscuro.

### Neutral & Surfaces
- **Caliza Base** (`#EFF2F1`): Fondo principal en modo claro; evita el deslumbramiento de `#FFFFFF`.
- **Caliza Contenedor Bajo / Alto** (`#E4E9E7` / `#D3DCDA`): Superficie tonal definida para tarjetas, selector y teclado `5+4` sin necesidad de bordes grises repetidos.
- **Tinta Mineral / Tinta Atenuada** (`#171E21` / `#4B585E`): Números fijos del enunciado (*givens*, `w700`), títulos y texto secundario en modo claro.
- **Filete Interno / Bloque Claro** (`#C6D0CE` / `#314147`): Trazos de `0.75 dp` entre celdas y `2 dp` entre bloques 3×3.
- **Pizarra Nocturna Base** (`#111618`): Fondo principal en modo oscuro sin halación.
- **Pizarra Contenedor Bajo / Alto** (`#192125` / `#243035`): Contenedores tonales diferenciados para tarjetas, teclado `5+4` y hojas modales en oscuro.
- **Tiza Mineral / Tiza Atenuada** (`#E8EFEF` / `#9BA9AE`): Números fijos del enunciado y etiquetas secundarias en modo oscuro.
- **Filete Interno / Bloque Oscuro** (`#2E3B40` / `#7D9299`): Trazos de `0.75 dp` y `2 dp` en modo oscuro.

### Semantic & Locked States
- **Error Claro / Oscuro** (`#B9382C` / `#F28B82`) con contenedores (`#FADBD7` / `#4D1F1B`): Conflictos directos (duplicados) y errores contra la solución, siempre acompañados de marca visual o texto además del color.
- **Éxito Claro / Oscuro** (`#2A7A58` / `#6FD1A3`): Onda de unidad completada (combos), desafíos diarios completados y verificación de victoria.
- **Superficie y Contenido Bloqueado Claro** (`#E4E8E7` / `#6F7C82`) y **Oscuro** (`#1A2225` / `#68767C`): Dificultades aún bloqueadas por nivel en el selector de nueva partida y badges pendientes.

### Named Rules
**The Amber Exclusivity Rule.** El ocre-ámbar (`#C47A16` / `#F0B44C`) nunca se usa como adorno ni en botones genéricos; queda reservado exclusivamente para Modo Notas activo, pistas educativas, trofeos e insignias ganadas, de modo que el jugador distinga sin leer si está escribiendo números definitivos o notas.
**The Zero-Halation Dark Slate Rule.** El modo oscuro nunca usa negro absoluto `#000000` ni blanco puro `#FFFFFF` en el tablero; se apoya en *Pizarra Nocturna* (`#111618`) y *Tiza Mineral* (`#E8EFEF`) para evitar halación en sesiones nocturnas largas.
**The Locked Honesty Rule.** Las dificultades bloqueadas por nivel no se ocultan ni simulan estar habilitadas: muestran superficie atenuada, ícono de candado y la etiqueta explícita del nivel requerido (`Nivel 3`, `Nivel 6`, `Nivel 10`, `Nivel 15`, `Nivel 20`).

## Typography
**UI Chrome Font / Data & Grid Font:** `Roboto` para navegación, títulos, botones y descripciones Material 3; `Atkinson Hyperlegible` (bundleada offline en `assets/fonts/`) con `fontFeatureSettings: [FontFeature.tabularFigures()]` (`tnum`) para todos los dígitos del tablero, notas 3×3, cronómetro, contadores de dígitos restantes y tablas de estadísticas.

### Hierarchy
- **Display** (`Roboto`, 500, `32 sp`, `1.20`): Nivel del jugador en Perfil y marcador principal de victoria.
- **Headline** (`Roboto`, 600, `22 sp`, `1.27`): Encabezados de sección en `Inicio`, `Desafíos diarios`, `Perfil`, `Ayuda` y `Configuración`.
- **Title** (`Roboto`, 600, `16 sp`, `1.35`): Títulos de tarjetas, categorías de configuración y barra superior.
- **Body** (`Roboto`, 400, `14 sp`, `1.43`): Explicación de pistas educativas, guía de ayuda y descripciones de configuración.
- **Label** (`Roboto`, 600, `12 sp`, `1.33`): Destinos de `NavigationBar`, píldoras de nivel requerido, estado `NOTAS` y etiquetas compactas.
- **Board Digit** (`AtkinsonHyperlegible`, `cellSize * 0.58`, `tnum`): Números fijos en `FontWeight.w700` (`caliza-ink` / `pizarra-chalk`) y números ingresados por el jugador en `FontWeight.w500` (`indigo-petroleo` / `indigo-petroleo-dark`).
- **Board Note 3×3** (`AtkinsonHyperlegible`, `cellSize * 0.25`, `w700`, `tnum`): Subgrilla estricta 3×3 dentro de cada celda vacía (`1–3` arriba, `4–6` medio, `7–9` abajo) sin colisiones entre dígitos.

## Layout
- **Orientación fija:** Vertical exclusiva (`DeviceOrientation.portraitUp`) con `edgeToEdge` respetando `SafeArea` (barra de estado, recortes de cámara y barra de gestos de Android).
- **Shell de 4 pestañas (`Inicio`, `Desafíos`, `Perfil`, `Ayuda`) + `Configuración` superior:** `NavigationBar` inferior Material 3 visible en las 4 vistas raíz; desaparece por completo al entrar al tablero.
- **Regla de banner en `Inicio`:** El slot reservado para banner (50–60 dp) vive anclado en la parte inferior de `Inicio` (encima de `NavigationBar`) y **desaparece al iniciar o continuar una partida**. Si la suscripción es `no_ads` o `premium`, el slot tampoco se renderiza en `Inicio`.
- **Presupuesto del Tablero 9×9 (sin scroll en `360×800 dp`):**
  1. Barra superior compacta (`48 dp`): Volver, título/dificultad, errores `x/3` (si está activo), cronómetro tabular y Pausa (Configuración y Reiniciar partida viven dentro del diálogo de Pausa).
  2. Tablero cuadrado `9×9` con márgenes laterales de `12 dp`, divisores internos de `0.75 dp` y líneas de bloque de `2 dp`.
  3. Área contextual entre tablero y teclado: **Tarjeta de Lógica** inline al pedir pista educativa o píldora interactiva `Entrada: Celda primero / Dígito primero` sincronizada con Configuración.
  4. Barra de herramientas de 4 acciones (`≥48×48 dp`): **Deshacer**, **Borrar**, **Notas** (con insignia `ON/OFF` en ocre-ámbar `#8F5608` sobre `#FCE7C2`), **Pista** (badge `1` mientras quede la gratis, ícono de video cuando requiera bonificado).
  5. Teclado numérico `1–9` en **2 filas (`5 + 4`)** con altura `≥52 dp`, espaciado `8 dp` y contador restante debajo de cada dígito.

## Elevation & Depth
El sistema privilegia la **elevación tonal de Material 3** (capas `ground` -> `containerLow` -> `containerHigh`) sin sombras decorativas pesadas ni bordes grises repetidos en todas las tarjetas. Solo se usan bordes cuando aportan semántica directa (celda seleccionada, Modo Notas activo, tarjetas de pista o teclado). Las hojas inferiores modales (selector de nueva partida, resumen de victoria/derrota) usan `containerHigh` y scrim semitransparente.

## Shapes
- **Marco del tablero 9×9 (`4 px` / `4 dp`):** Esquinas contenidas para preservar la geometría ortogonal de filas, columnas y bloques.
- **Teclas del teclado `5+4` y chips (`8 px` / `8 dp`):** Tacto firme de botón instrumental.
- **Tarjetas, selector de dificultad e insignias (`12 px` / `12 dp`):** Radio estándar para agrupaciones de contenido.
- **Hojas modales y diálogos (`16 px` / `16 dp`):** Contenedores emergentes de Material 3.
- **Píldoras de estado (`999 px`):** Indicador activo de **Modo Notas**, badges de nivel requerido (`Nivel 6`) y chips de estado de cuenta.

## Components
- **Tablero 9×9, Foco en 3 Niveles y Animaciones Recalibradas:** Grilla cuadrada con divisores internos de `0.75 dp` y de bloque 3×3 de `2 dp`. Foco en 3 niveles diferenciados (`220 ms`, `Curves.easeOutCubic`): lavado suave en fila/columna/bloque, relleno intermedio en dígitos iguales y mayor contraste en la celda seleccionada (`#AAD6E0` en claro, `#194D59` en oscuro + borde sólido `2 dp`). Duplicados directos resaltan ambas celdas en conflicto; errores lógicos contra la solución (sin duplicado) muestran un marcador sutil en la esquina superior derecha. Sacudida de error de `380 ms` con 3 oscilaciones amortiguadas; onda escalonada de combo de `550 ms` (`45 ms` de retardo por celda con destello de escala + color); y victoria con `650 ms` de espera sobre el tablero completo antes de mostrar el resumen (saltable al tocar y respetando `disableAnimations`).
- **Subgrilla de Notas 3×3:** Cada celda vacía reserva 9 ranuras fijas (3×3 estrictas sin colisiones). Los candidatos activos se muestran en `AtkinsonHyperlegible` bold `tnum` (`cellSize * 0.25`).
- **Toggle Inequívoco de Modo Notas:** Botón con ícono de lápiz + `Notas` + insignia explícita `ON`/`OFF` en ocre-ámbar (texto `#8F5608` en claro).
- **Tarjeta de Lógica Inline (Pista Educativa):** Aparece justo debajo del tablero mostrando técnica y explicación en español mientras las celdas de soporte se iluminan en ámbar. En barra, Pista muestra badge `1` mientras queda la gratis y cambia a ícono de video cuando requiere bonificado.
- **Teclado Numérico `5+4` con Contador Restante:** Fila superior `1–5`, fila inferior `6–9` centrada; cada botón mide al menos `48×52 dp`, muestra el dígito en `AtkinsonHyperlegible` y debajo el número restante (`0–9`).
- **Selector de Dificultad (Desbloqueado vs Bloqueado):** Cabecera con barra de progreso al siguiente nivel y lista de 6 tarjetas mostrando siempre la EXP base (incluso bloqueadas). Mantiene desbloqueo por nivel (`Medio` 3, `Difícil` 6, `Experto` 10, `Maestro` 15, `Extremo` 20), y permite desbloquear hasta `Experto` si se gana 1 partida sin errores en `Medio` (`Maestro` Nv.15 y `Extremo` Nv.20 quedan ligados al nivel).
- **Trofeo Mensual y Calendario (Desafíos Diarios):** Tarjeta superior con trofeo geométrico en 3 estados (pendiente / en progreso / completado dorado) y progreso `X / D días`; debajo, calendario mensual con estado de cada fecha y acceso directo al desafío del día.
- **Perfil (Cuenta, Nivel/EXP, Estadísticas e Insignias):** Tarjeta superior de cuenta (`Invitado local` con botones de vincular Google/correo, o cuenta conectada con estado de sincronización), barra de EXP (`200 + 70*(L-1)`), tabla `tabular-nums` por las 6 dificultades y grilla de las **12 insignias** en 3 estados visuales.
- **Configuración en 3 Categorías:** Listado Material 3 agrupado bajo encabezados claros: `Visual y audio`, `Asistencia en tablero` y `Reglas y notas` (incluyendo el selector *Celda primero* vs *Dígito primero*).

## Do's and Don'ts
### Do:
- **Do** usar `AtkinsonHyperlegible` con `tnum` para todos los dígitos del tablero, notas 3×3, temporizador y estadísticas tabulares.
- **Do** ocultar por completo el slot de banner publicitario al ingresar al tablero de juego.
- **Do** mantener todas las áreas táctiles del tablero de herramientas y del teclado `5+4` en `≥48×48 dp` con al menos `8 dp` de separación.
- **Do** mostrar las dificultades bloqueadas con ícono de candado, superficie atenuada y el nivel exacto requerido (`Nivel 3`, `6`, `10`, `15`, `20`), manteniendo los desafíos diarios accesibles desde Nivel `1`.
- **Do** validar modo claro (*Caliza*), modo oscuro (*Pizarra Nocturna*) y escalado de fuente (`1.3x`) en dispositivo/emulador Android.

### Don't:
- **Don't** mostrar banners, anuncios intersticiales ni promociones en medio de una partida activa.
- **Don't** usar negro `#000000` ni blanco `#FFFFFF` puros en las superficies principales del tablero.
- **Don't** usar el color ocre-ámbar para elementos decorativos genéricos; reservarlo estrictamente para Notas activas, pistas educativas y trofeos/insignias.
- **Don't** permitir desplazamiento vertical en la pantalla del Tablero 9×9 ni usar controles estilo iOS (switches Cupertino o navegación inferior dentro del juego).
