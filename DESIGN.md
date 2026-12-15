---
name: Nona Sudoku
description: Pizarra de Estudio — Sudoku vertical para Android en Material 3 con alto contraste sostenido, notas 3x3 legibles y cero interrupciones durante la partida.
colors:
  caliza-ground: "#F2F4F3"
  caliza-container-low: "#E8ECEB"
  caliza-container-high: "#DCE2E0"
  caliza-ink: "#171E21"
  caliza-ink-muted: "#4B585E"
  caliza-grid-hairline: "#C9D2D0"
  caliza-grid-block: "#314147"
  pizarra-ground: "#111618"
  pizarra-container-low: "#182023"
  pizarra-container-high: "#222C30"
  pizarra-chalk: "#E8EFEF"
  pizarra-chalk-muted: "#9BA9AE"
  pizarra-grid-hairline: "#2E3B40"
  pizarra-grid-block: "#7D9299"
  indigo-petroleo: "#1F5E6B"
  indigo-petroleo-container: "#CBE6EC"
  indigo-petroleo-dark: "#68C3D4"
  indigo-petroleo-container-dark: "#123C46"
  ocre-ambar: "#C47A16"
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
    textColor: "{colors.ocre-ambar}"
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

Nona Sudoku está diseñada para sesiones largas y concentradas en teléfonos Android en orientación vertical fija, evitando la fatiga visual de los blancos puros quemados y la saturación de los negros OLED absolutos. El sistema visual toma su disciplina de una pizarra mineral de estudio: superficie **Caliza** en modo claro y **Pizarra Nocturna** en modo oscuro, con líneas estructurales nítidas de 1 dp y 2 dp y una jerarquía cromática estricta donde el color trabaja únicamente para orientar la lógica.

Se rechazan explícitamente los clones genéricos con adornos plásticos, sombras pesadas, gradientes decorativos, tipografías ornamentales sobre números y cualquier banner o distracción dentro del tablero activo. Cada pantalla obedece a Material 3 nativo para Android con áreas táctiles cómodas (`≥48×48 dp`) y lectura tabular sin saltos de ancho.

**Key Characteristics:**
- Superficies minerales mates (*Caliza* en claro, *Pizarra Nocturna* en oscuro) calibradas para sesiones prolongadas.
- Dos voces tipográficas claras: `Roboto` para controles y navegación Material 3, y `Atkinson Hyperlegible` con `tabular-nums` (`tnum`) para todo dato numérico del tablero, notas 3×3, cronómetro y estadísticas.
- Separación cromática binaria entre entrada normal (**Índigo-Petróleo**) y Modo Notas / pistas educativas / trofeos (**Ocre-Ámbar**).
- Presupuesto de alto completo sin scroll ni banners durante la partida (teclado numérico `5+4` y barra de herramientas inline).

## Colors
La paleta sigue el esquema de roles Material 3 (`primary`, `tertiary`, `surface`, `surfaceContainer`, `outline`, `error`) adaptado a dos temas de primera clase: *Caliza* (claro) y *Pizarra Nocturna* (oscuro).

### Primary
- **Índigo-Petróleo Claro** (`#1F5E6B`): Acción principal, dígitos ingresados por el jugador, selección activa de celda en modo normal y pestaña seleccionada en `NavigationBar`.
- **Contenedor Índigo-Petróleo Claro** (`#CBE6EC`): Tinte sutil para el cruce de foco en fila/columna/bloque (*Foco de Lente Lógica*) y resaltado de dígitos iguales.
- **Índigo-Petróleo Oscuro** (`#68C3D4`): Equivalente de alta legibilidad sobre *Pizarra Nocturna* para dígitos de usuario, celda activa y acciones primarias.
- **Contenedor Índigo-Petróleo Oscuro** (`#123C46`): Lavado suave del cruce de foco y resaltado de coincidencias en modo oscuro.

### Tertiary (Exclusivo para Notas, Pistas Educativas y Trofeos)
- **Ocre-Ámbar Claro** (`#C47A16`): Borde del tablero/celda e indicador de botón cuando el **Modo Notas** está encendido, ícono de pista educativa y medalla/trofeo mensual.
- **Contenedor Ocre-Ámbar Claro** (`#FCE7C2`): Fondo de la píldora/botón activo de Notas y de la **Tarjeta de Lógica** inline de pista educativa.
- **Ocre-Ámbar Oscuro** (`#F0B44C`): Equivalente ámbar de alto contraste en modo oscuro para Modo Notas, pistas y logros.
- **Contenedor Ocre-Ámbar Oscuro** (`#463110`): Fondo cálido contenido para estado activo de Notas y tarjeta de pista educativa en modo oscuro.

### Neutral & Surfaces
- **Caliza Base** (`#F2F4F3`): Fondo principal en modo claro; evita el deslumbramiento de `#FFFFFF`.
- **Caliza Contenedor Bajo / Alto** (`#E8ECEB` / `#DCE2E0`): Superficie de teclas del teclado `5+4`, tarjetas de estadísticas, barra de navegación y tarjetas de inicio.
- **Tinta Mineral / Tinta Atenuada** (`#171E21` / `#4B585E`): Números fijos del enunciado (*givens*), títulos y texto secundario en modo claro.
- **Filete Interno / Bloque Claro** (`#C9D2D0` / `#314147`): Trazos de `1 dp` entre celdas y `2 dp` entre bloques 3×3.
- **Pizarra Nocturna Base** (`#111618`): Fondo principal en modo oscuro sin halación.
- **Pizarra Contenedor Bajo / Alto** (`#182023` / `#222C30`): Contenedores tonales, teclado `5+4`, tarjetas y hojas modales en oscuro.
- **Tiza Mineral / Tiza Atenuada** (`#E8EFEF` / `#9BA9AE`): Números fijos del enunciado y etiquetas secundarias en modo oscuro.
- **Filete Interno / Bloque Oscuro** (`#2E3B40` / `#7D9299`): Trazos de `1 dp` y `2 dp` en modo oscuro.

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
- **Board Digit** (`AtkinsonHyperlegible`, 700, `22 sp` escalable al tamaño de celda, `tnum`): Números fijos (`caliza-ink` / `pizarra-chalk`) y números colocados por el usuario (`indigo-petroleo` / `indigo-petroleo-dark`).
- **Board Note 3×3** (`AtkinsonHyperlegible`, 700, `10 sp` proporcional a celda, `tnum`): Subgrilla fija de 3×3 posiciones dentro de cada celda vacía (`1–3` arriba, `4–6` medio, `7–9` abajo).

## Layout
- **Orientación fija:** Vertical exclusiva (`DeviceOrientation.portraitUp`) con `edgeToEdge` respetando `SafeArea` (barra de estado, recortes de cámara y barra de gestos de Android).
- **Shell de 4 pestañas (`Inicio`, `Desafíos`, `Perfil`, `Ayuda`) + `Configuración` superior:** `NavigationBar` inferior Material 3 visible en las 4 vistas raíz; desaparece por completo al entrar al tablero.
- **Regla de banner en `Inicio`:** El slot reservado para banner (50–60 dp) vive anclado en la parte inferior de `Inicio` (encima de `NavigationBar`) y **desaparece al iniciar o continuar una partida**. Si la suscripción es `no_ads` o `premium`, el slot tampoco se renderiza en `Inicio`.
- **Presupuesto del Tablero 9×9 (sin scroll en `360×800 dp`):**
  1. Barra superior compacta (`48 dp`): Volver, título/dificultad, errores `x/3` (si está activo), cronómetro tabular, Pausa y Configuración.
  2. Tablero cuadrado `9×9` con margen horizontal `12–16 dp` y trazo nítido.
  3. Área contextual entre tablero y teclado: **Tarjeta de Lógica** inline al pedir pista educativa (sin tapar el tablero) o banda compacta de feedback de combo.
  4. Barra de herramientas de 4 acciones (`≥48×48 dp`): **Deshacer**, **Borrar**, **Notas** (píldora con flip ámbar inequívoco), **Pista** (`1 gratis` o ícono bonificado).
  5. Teclado numérico `1–9` en **2 filas (`5 + 4`)** con altura `56 dp`, espaciado `8 dp` y contador restante debajo de cada dígito.

## Elevation & Depth
El sistema privilegia la **elevación tonal de Material 3** (capas `ground` -> `containerLow` -> `containerHigh`) sin sombras decorativas pesadas. Las tarjetas de dificultad, estadísticas y el teclado numérico se separan por contraste de tono y bordes de `1 dp` (`caliza-grid-hairline` / `pizarra-grid-hairline`) cuando se requiere delimitación. Solo las hojas inferiores modales (selector de nueva partida, resumen de victoria/derrota) usan elevación modal estándar de Material 3 (`3 dp`) con scrim semitransparente.

## Shapes
- **Marco del tablero 9×9 (`4 px` / `4 dp`):** Esquinas contenidas para preservar la geometría ortogonal de filas, columnas y bloques.
- **Teclas del teclado `5+4` y chips (`8 px` / `8 dp`):** Tacto firme de botón instrumental.
- **Tarjetas, selector de dificultad e insignias (`12 px` / `12 dp`):** Radio estándar para agrupaciones de contenido.
- **Hojas modales y diálogos (`16 px` / `16 dp`):** Contenedores emergentes de Material 3.
- **Píldoras de estado (`999 px`):** Indicador activo de **Modo Notas**, badges de nivel requerido (`Nivel 6`) y chips de estado de cuenta.

## Components
- **Tablero 9×9 y Foco de Lente Lógica:** Grilla cuadrada con divisores internos de `1 dp` y de bloque 3×3 de `2 dp`. La celda enfocada lleva borde sólido de `2 dp` (`indigo-petroleo` en modo normal, `ocre-ámbar` en Modo Notas); su fila, columna y bloque reciben lavado suave (`indigo-petroleo-container` al 35%), y los dígitos coincidentes en todo el tablero se destacan con un relleno tonal nítido. Al completar fila, columna, bloque o los 9 dígitos de un número se ejecuta una onda en cascada de `180 ms` en `success` (respetando la preferencia del sistema de reducir animaciones con tinte instantáneo).
- **Subgrilla de Notas 3×3:** Cada celda vacía reserva 9 ranuras fijas (3×3). Los candidatos activos se muestran en `AtkinsonHyperlegible` bold `tnum` con alto contraste; en Modo Notas la tecla de un dígito ya presente como nota en la celda seleccionada muestra estado seleccionado en ámbar.
- **Toggle Inequívoco de Modo Notas:** Botón con ícono de lápiz + etiqueta `Notas` + chip `ON/OFF`. Al activarse cambia su fondo a `ocre-ámbar-container`, su contenido a `ocre-ámbar` y tiñe el borde de foco del tablero y las teclas numéricas al espectro ámbar.
- **Tarjeta de Lógica Inline (Pista Educativa):** Aparece justo debajo del tablero (reemplazando temporalmente la banda de herramientas o como panel compacto sin cubrir el 9×9) mostrando el nombre de la técnica (p. ej. *Candidato único oculto en bloque*) y la explicación en español mientras las celdas de soporte se iluminan en ámbar.
- **Teclado Numérico `5+4` con Contador Restante:** Fila superior `1–5`, fila inferior `6–9` centrada; cada botón mide al menos `48×56 dp`, muestra el dígito en `AtkinsonHyperlegible` y debajo el número restante (`0–9`). Cuando un dígito llega a `0` restantes, el botón se atenúa suavemente y queda inactivo para evitar errores innecesarios.
- **Selector de Dificultad (Desbloqueado vs Bloqueado):** Lista vertical de 6 tarjetas (`Fácil` Nv.1, `Medio` Nv.3, `Difícil` Nv.6, `Experto` Nv.10, `Maestro` Nv.15, `Extremo` Nv.20). Las desbloqueadas muestran rango de pistas/EXP base y flecha de inicio; las bloqueadas usan `locked-surface`, texto en `locked-content`, ícono de candado y píldora `Nivel X` sin disparar partida al tocarse (muestran feedback breve indicando cuánta EXP falta).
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
