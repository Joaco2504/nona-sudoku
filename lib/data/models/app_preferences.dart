import 'dart:convert';

import '../../domain/models/sudoku_game_state.dart';

/// Preferencias de Configuración agrupadas en 3 categorías:
/// Visual y audio, Asistencia en tablero, Reglas y notas.
class AppPreferences {
  const AppPreferences({
    this.themePreference = 'system',
    this.soundEnabled = true,
    this.hapticsEnabled = true,
    this.highlightSameDigits = true,
    this.highlightPeers = true,
    this.autoCheckErrors = true,
    this.highlightDuplicates = true,
    this.showRemainingCounter = true,
    this.showTimer = true,
    this.highlightCombos = true,
    this.mistakeLimitEnabled = true,
    this.autoClearNotes = true,
    this.inputMode = 'cell_first',
  });

  // Visual y audio
  final String themePreference; // 'system' | 'light' | 'dark'
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool highlightSameDigits;
  final bool highlightPeers;

  // Asistencia en tablero
  final bool autoCheckErrors;
  final bool highlightDuplicates;
  final bool showRemainingCounter;
  final bool showTimer;
  final bool highlightCombos;

  // Reglas y notas
  final bool mistakeLimitEnabled;
  final bool autoClearNotes;
  final String inputMode; // 'cell_first' | 'digit_first'

  bool get isDigitFirst => inputMode == 'digit_first';

  SudokuGameConfig toGameConfig() {
    return SudokuGameConfig(
      autoClearNotes: autoClearNotes,
      autoCheckErrors: autoCheckErrors,
      mistakeLimitEnabled: mistakeLimitEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'theme_preference': themePreference,
      'sound_enabled': soundEnabled,
      'haptics_enabled': hapticsEnabled,
      'highlight_same_digits': highlightSameDigits,
      'highlight_peers': highlightPeers,
      'auto_check_errors': autoCheckErrors,
      'highlight_duplicates': highlightDuplicates,
      'show_remaining_counter': showRemainingCounter,
      'show_timer': showTimer,
      'highlight_combos': highlightCombos,
      'mistake_limit_enabled': mistakeLimitEnabled,
      'auto_clear_notes': autoClearNotes,
      'input_mode': inputMode,
    };
  }

  String toJsonString() => jsonEncode(toJson());

  factory AppPreferences.fromJson(Map<String, dynamic> json) {
    final rawTheme = json['theme_preference'];
    final theme = (rawTheme is String &&
            (rawTheme == 'system' ||
                rawTheme == 'light' ||
                rawTheme == 'dark'))
        ? rawTheme
        : 'system';

    final rawInput = json['input_mode'];
    final input = (rawInput is String &&
            (rawInput == 'cell_first' || rawInput == 'digit_first'))
        ? rawInput
        : 'cell_first';

    return AppPreferences(
      themePreference: theme,
      soundEnabled: _readBool(json['sound_enabled'], true),
      hapticsEnabled: _readBool(json['haptics_enabled'], true),
      highlightSameDigits: _readBool(json['highlight_same_digits'], true),
      highlightPeers: _readBool(json['highlight_peers'], true),
      autoCheckErrors: _readBool(json['auto_check_errors'], true),
      highlightDuplicates: _readBool(json['highlight_duplicates'], true),
      showRemainingCounter: _readBool(json['show_remaining_counter'], true),
      showTimer: _readBool(json['show_timer'], true),
      highlightCombos: _readBool(json['highlight_combos'], true),
      mistakeLimitEnabled: _readBool(json['mistake_limit_enabled'], true),
      autoClearNotes: _readBool(json['auto_clear_notes'], true),
      inputMode: input,
    );
  }

  factory AppPreferences.fromJsonString(String raw) {
    if (raw.trim().isEmpty) return const AppPreferences();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AppPreferences.fromJson(decoded);
      }
      if (decoded is Map) {
        return AppPreferences.fromJson(
          decoded.map((k, v) => MapEntry('$k', v)),
        );
      }
    } catch (_) {
      // Fallback limpio ante JSON corrupto local
    }
    return const AppPreferences();
  }

  static bool _readBool(Object? value, bool fallback) {
    return value is bool ? value : fallback;
  }

  AppPreferences copyWith({
    String? themePreference,
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? highlightSameDigits,
    bool? highlightPeers,
    bool? autoCheckErrors,
    bool? highlightDuplicates,
    bool? showRemainingCounter,
    bool? showTimer,
    bool? highlightCombos,
    bool? mistakeLimitEnabled,
    bool? autoClearNotes,
    String? inputMode,
  }) {
    return AppPreferences(
      themePreference: themePreference ?? this.themePreference,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      highlightSameDigits: highlightSameDigits ?? this.highlightSameDigits,
      highlightPeers: highlightPeers ?? this.highlightPeers,
      autoCheckErrors: autoCheckErrors ?? this.autoCheckErrors,
      highlightDuplicates: highlightDuplicates ?? this.highlightDuplicates,
      showRemainingCounter: showRemainingCounter ?? this.showRemainingCounter,
      showTimer: showTimer ?? this.showTimer,
      highlightCombos: highlightCombos ?? this.highlightCombos,
      mistakeLimitEnabled: mistakeLimitEnabled ?? this.mistakeLimitEnabled,
      autoClearNotes: autoClearNotes ?? this.autoClearNotes,
      inputMode: inputMode ?? this.inputMode,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppPreferences &&
            other.themePreference == themePreference &&
            other.soundEnabled == soundEnabled &&
            other.hapticsEnabled == hapticsEnabled &&
            other.highlightSameDigits == highlightSameDigits &&
            other.highlightPeers == highlightPeers &&
            other.autoCheckErrors == autoCheckErrors &&
            other.highlightDuplicates == highlightDuplicates &&
            other.showRemainingCounter == showRemainingCounter &&
            other.showTimer == showTimer &&
            other.highlightCombos == highlightCombos &&
            other.mistakeLimitEnabled == mistakeLimitEnabled &&
            other.autoClearNotes == autoClearNotes &&
            other.inputMode == inputMode);
  }

  @override
  int get hashCode => Object.hash(
        themePreference,
        soundEnabled,
        hapticsEnabled,
        highlightSameDigits,
        highlightPeers,
        autoCheckErrors,
        highlightDuplicates,
        showRemainingCounter,
        showTimer,
        highlightCombos,
        mistakeLimitEnabled,
        autoClearNotes,
        inputMode,
      );
}
