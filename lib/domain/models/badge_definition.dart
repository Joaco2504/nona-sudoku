enum BadgeCategory {
  consistency,
  mastery,
  precision,
  speedAndVolume,
}

/// Definición estática de cada una de las 12 insignias oficiales de Nona Sudoku.
class BadgeDefinition {
  const BadgeDefinition({
    required this.key,
    required this.titleEs,
    required this.descriptionEs,
    required this.category,
    required this.target,
  });

  final String key;
  final String titleEs;
  final String descriptionEs;
  final BadgeCategory category;
  final int target;
}

/// Estado evaluado de progreso y desbloqueo de una insignia.
class BadgeProgress {
  const BadgeProgress({
    required this.definition,
    required this.progress,
    required this.unlockedAt,
  });

  final BadgeDefinition definition;
  final int progress;
  final DateTime? unlockedAt;

  bool get isUnlocked => unlockedAt != null;
  double get ratio =>
      definition.target <= 0 ? 1.0 : (progress / definition.target).clamp(0.0, 1.0);
}

/// Catálogo oficial de las 12 insignias (mix equilibrado).
const List<BadgeDefinition> kNonaBadges = [
  BadgeDefinition(
    key: 'first_win',
    titleEs: 'Primer Paso',
    descriptionEs: 'Completa tu primera partida de Sudoku.',
    category: BadgeCategory.consistency,
    target: 1,
  ),
  BadgeDefinition(
    key: 'daily_streak_7',
    titleEs: 'Semana Constante',
    descriptionEs: 'Alcanza una racha de 7 días jugando.',
    category: BadgeCategory.consistency,
    target: 7,
  ),
  BadgeDefinition(
    key: 'monthly_trophy',
    titleEs: 'Trofeo Mensual',
    descriptionEs: 'Completa todos los desafíos diarios de un mes.',
    category: BadgeCategory.consistency,
    target: 1,
  ),
  BadgeDefinition(
    key: 'hard_conqueror',
    titleEs: 'Mente Templada',
    descriptionEs: 'Gana 10 partidas en Difícil o superior.',
    category: BadgeCategory.mastery,
    target: 10,
  ),
  BadgeDefinition(
    key: 'expert_solver',
    titleEs: 'Lógica Fina',
    descriptionEs: 'Gana 5 partidas en Experto o superior.',
    category: BadgeCategory.mastery,
    target: 5,
  ),
  BadgeDefinition(
    key: 'extreme_master',
    titleEs: 'Cima Nona',
    descriptionEs: 'Completa una partida en dificultad Extremo.',
    category: BadgeCategory.mastery,
    target: 1,
  ),
  BadgeDefinition(
    key: 'flawless_first',
    titleEs: 'Sin Mancha',
    descriptionEs: 'Gana una partida sin errores ni pistas.',
    category: BadgeCategory.precision,
    target: 1,
  ),
  BadgeDefinition(
    key: 'flawless_10',
    titleEs: 'Pulso Firme',
    descriptionEs: 'Suma 10 partidas perfectas (0 errores, 0 pistas).',
    category: BadgeCategory.precision,
    target: 10,
  ),
  BadgeDefinition(
    key: 'pure_logic_notes',
    titleEs: 'Cuaderno Limpio',
    descriptionEs: 'Gana 5 partidas en Medio o superior sin usar pistas.',
    category: BadgeCategory.precision,
    target: 5,
  ),
  BadgeDefinition(
    key: 'speed_easy',
    titleEs: 'Lectura Rápida',
    descriptionEs: 'Completa una partida Fácil en menos de 3 minutos.',
    category: BadgeCategory.speedAndVolume,
    target: 1,
  ),
  BadgeDefinition(
    key: 'speed_medium',
    titleEs: 'Ritmo Ágil',
    descriptionEs: 'Completa una partida Medio en menos de 6 minutos.',
    category: BadgeCategory.speedAndVolume,
    target: 1,
  ),
  BadgeDefinition(
    key: 'veteran_50',
    titleEs: 'Veterano del 9x9',
    descriptionEs: 'Alcanza 50 victorias en total.',
    category: BadgeCategory.speedAndVolume,
    target: 50,
  ),
];
