import 'package:flutter/material.dart';

/// Tokens de color semánticos y del tablero de Nona Sudoku ("Pizarra de Estudio").
@immutable
class NonaColors extends ThemeExtension<NonaColors> {
  const NonaColors({
    required this.boardBackground,
    required this.gridHairline,
    required this.gridBlockLine,
    required this.givenDigit,
    required this.userDigit,
    required this.peerHighlight,
    required this.matchingDigitHighlight,
    required this.selectedCellFill,
    required this.selectedCellBorder,
    required this.notesAccent,
    required this.notesAccentText,
    required this.notesAccentContainer,
    required this.notesDigit,
    required this.success,
    required this.lockedSurface,
    required this.lockedContent,
  });

  final Color boardBackground;
  final Color gridHairline;
  final Color gridBlockLine;
  final Color givenDigit;
  final Color userDigit;
  final Color peerHighlight;
  final Color matchingDigitHighlight;
  final Color selectedCellFill;
  final Color selectedCellBorder;
  final Color notesAccent;
  final Color notesAccentText;
  final Color notesAccentContainer;
  final Color notesDigit;
  final Color success;
  final Color lockedSurface;
  final Color lockedContent;

  static const NonaColors light = NonaColors(
    boardBackground: Color(0xFFF2F4F3),
    gridHairline: Color(0xFFC6D0CE),
    gridBlockLine: Color(0xFF314147),
    givenDigit: Color(0xFF171E21),
    userDigit: Color(0xFF1F5E6B),
    peerHighlight: Color(0xFFE5ECEA),
    matchingDigitHighlight: Color(0xFFCDE3E9),
    selectedCellFill: Color(0xFFAAD6E0),
    selectedCellBorder: Color(0xFF1F5E6B),
    notesAccent: Color(0xFFC47A16),
    notesAccentText: Color(0xFF8F5608),
    notesAccentContainer: Color(0xFFFCE7C2),
    notesDigit: Color(0xFF4B585E),
    success: Color(0xFF2A7A58),
    lockedSurface: Color(0xFFE4E8E7),
    lockedContent: Color(0xFF6F7C82),
  );

  static const NonaColors dark = NonaColors(
    boardBackground: Color(0xFF111618),
    gridHairline: Color(0xFF2E3B40),
    gridBlockLine: Color(0xFF7D9299),
    givenDigit: Color(0xFFE8EFEF),
    userDigit: Color(0xFF68C3D4),
    peerHighlight: Color(0xFF192226),
    matchingDigitHighlight: Color(0xFF133640),
    selectedCellFill: Color(0xFF194D59),
    selectedCellBorder: Color(0xFF68C3D4),
    notesAccent: Color(0xFFF0B44C),
    notesAccentText: Color(0xFFF0B44C),
    notesAccentContainer: Color(0xFF463110),
    notesDigit: Color(0xFF9BA9AE),
    success: Color(0xFF6FD1A3),
    lockedSurface: Color(0xFF1A2225),
    lockedContent: Color(0xFF68767C),
  );

  @override
  NonaColors copyWith({
    Color? boardBackground,
    Color? gridHairline,
    Color? gridBlockLine,
    Color? givenDigit,
    Color? userDigit,
    Color? peerHighlight,
    Color? matchingDigitHighlight,
    Color? selectedCellFill,
    Color? selectedCellBorder,
    Color? notesAccent,
    Color? notesAccentText,
    Color? notesAccentContainer,
    Color? notesDigit,
    Color? success,
    Color? lockedSurface,
    Color? lockedContent,
  }) {
    return NonaColors(
      boardBackground: boardBackground ?? this.boardBackground,
      gridHairline: gridHairline ?? this.gridHairline,
      gridBlockLine: gridBlockLine ?? this.gridBlockLine,
      givenDigit: givenDigit ?? this.givenDigit,
      userDigit: userDigit ?? this.userDigit,
      peerHighlight: peerHighlight ?? this.peerHighlight,
      matchingDigitHighlight:
          matchingDigitHighlight ?? this.matchingDigitHighlight,
      selectedCellFill: selectedCellFill ?? this.selectedCellFill,
      selectedCellBorder: selectedCellBorder ?? this.selectedCellBorder,
      notesAccent: notesAccent ?? this.notesAccent,
      notesAccentText: notesAccentText ?? this.notesAccentText,
      notesAccentContainer: notesAccentContainer ?? this.notesAccentContainer,
      notesDigit: notesDigit ?? this.notesDigit,
      success: success ?? this.success,
      lockedSurface: lockedSurface ?? this.lockedSurface,
      lockedContent: lockedContent ?? this.lockedContent,
    );
  }

  @override
  NonaColors lerp(ThemeExtension<NonaColors>? other, double t) {
    if (other is! NonaColors) return this;
    return NonaColors(
      boardBackground: Color.lerp(boardBackground, other.boardBackground, t)!,
      gridHairline: Color.lerp(gridHairline, other.gridHairline, t)!,
      gridBlockLine: Color.lerp(gridBlockLine, other.gridBlockLine, t)!,
      givenDigit: Color.lerp(givenDigit, other.givenDigit, t)!,
      userDigit: Color.lerp(userDigit, other.userDigit, t)!,
      peerHighlight: Color.lerp(peerHighlight, other.peerHighlight, t)!,
      matchingDigitHighlight: Color.lerp(
        matchingDigitHighlight,
        other.matchingDigitHighlight,
        t,
      )!,
      selectedCellFill: Color.lerp(
        selectedCellFill,
        other.selectedCellFill,
        t,
      )!,
      selectedCellBorder: Color.lerp(
        selectedCellBorder,
        other.selectedCellBorder,
        t,
      )!,
      notesAccent: Color.lerp(notesAccent, other.notesAccent, t)!,
      notesAccentText: Color.lerp(notesAccentText, other.notesAccentText, t)!,
      notesAccentContainer: Color.lerp(
        notesAccentContainer,
        other.notesAccentContainer,
        t,
      )!,
      notesDigit: Color.lerp(notesDigit, other.notesDigit, t)!,
      success: Color.lerp(success, other.success, t)!,
      lockedSurface: Color.lerp(lockedSurface, other.lockedSurface, t)!,
      lockedContent: Color.lerp(lockedContent, other.lockedContent, t)!,
    );
  }
}

/// Esquemas Material 3 para modo claro (Caliza) y oscuro (Pizarra Nocturna).
abstract final class NonaColorSchemes {
  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1F5E6B),
    onPrimary: Color(0xFFF2F4F3),
    primaryContainer: Color(0xFFCBE6EC),
    onPrimaryContainer: Color(0xFF0B252B),
    secondary: Color(0xFF4B585E),
    onSecondary: Color(0xFFF2F4F3),
    secondaryContainer: Color(0xFFDCE2E0),
    onSecondaryContainer: Color(0xFF171E21),
    tertiary: Color(0xFFC47A16),
    onTertiary: Color(0xFFF2F4F3),
    tertiaryContainer: Color(0xFFFCE7C2),
    onTertiaryContainer: Color(0xFF463110),
    error: Color(0xFFB9382C),
    onError: Color(0xFFF2F4F3),
    errorContainer: Color(0xFFFADBD7),
    onErrorContainer: Color(0xFF4D1F1B),
    surface: Color(0xFFEFF2F1),
    onSurface: Color(0xFF171E21),
    surfaceContainerLowest: Color(0xFFF4F6F5),
    surfaceContainerLow: Color(0xFFE4E9E7),
    surfaceContainer: Color(0xFFDCE3E0),
    surfaceContainerHigh: Color(0xFFD3DCDA),
    surfaceContainerHighest: Color(0xFFC9D3D0),
    onSurfaceVariant: Color(0xFF4B585E),
    outline: Color(0xFF7B8A90),
    outlineVariant: Color(0xFFC6D0CE),
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF68C3D4),
    onPrimary: Color(0xFF0B252B),
    primaryContainer: Color(0xFF123C46),
    onPrimaryContainer: Color(0xFFCBE6EC),
    secondary: Color(0xFF9BA9AE),
    onSecondary: Color(0xFF111618),
    secondaryContainer: Color(0xFF222C30),
    onSecondaryContainer: Color(0xFFE8EFEF),
    tertiary: Color(0xFFF0B44C),
    onTertiary: Color(0xFF2F1F08),
    tertiaryContainer: Color(0xFF463110),
    onTertiaryContainer: Color(0xFFFCE7C2),
    error: Color(0xFFF28B82),
    onError: Color(0xFF4D1F1B),
    errorContainer: Color(0xFF4D1F1B),
    onErrorContainer: Color(0xFFFADBD7),
    surface: Color(0xFF111618),
    onSurface: Color(0xFFE8EFEF),
    surfaceContainerLowest: Color(0xFF111618),
    surfaceContainerLow: Color(0xFF192125),
    surfaceContainer: Color(0xFF1E272C),
    surfaceContainerHigh: Color(0xFF243035),
    surfaceContainerHighest: Color(0xFF2D3B41),
    onSurfaceVariant: Color(0xFF9BA9AE),
    outline: Color(0xFF7D9299),
    outlineVariant: Color(0xFF2E3B40),
  );
}
