import 'package:flutter/material.dart';

/// Escala tipográfica de Nona Sudoku:
/// Roboto para navegación/controles Material 3 y AtkinsonHyperlegible
/// con cifras tabulares (`tnum`) para tablero, notas 3x3 y métricas.
abstract final class NonaTypography {
  static const String dataFontFamily = 'AtkinsonHyperlegible';
  static const List<FontFeature> tabularFeatures = [
    FontFeature.tabularFigures(),
  ];

  static TextTheme buildTextTheme(ColorScheme scheme) {
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w500,
        height: 1.2,
        color: scheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.27,
        color: scheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        letterSpacing: 0.1,
        color: scheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.43,
        letterSpacing: 0.2,
        color: scheme.onSurface,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.33,
        letterSpacing: 0.35,
        color: scheme.onSurfaceVariant,
      ),
    );
  }

  static TextStyle boardDigit({
    required Color color,
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: dataFontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: 1.1,
      color: color,
      fontFeatures: tabularFeatures,
    );
  }

  static TextStyle boardNote({
    required Color color,
    double fontSize = 10,
  }) {
    return TextStyle(
      fontFamily: dataFontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1.0,
      color: color,
      fontFeatures: tabularFeatures,
    );
  }

  static TextStyle tabularData({
    required Color color,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: dataFontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: 1.2,
      color: color,
      fontFeatures: tabularFeatures,
    );
  }
}
