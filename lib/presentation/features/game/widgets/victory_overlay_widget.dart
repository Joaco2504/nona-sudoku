import 'package:flutter/material.dart';

import '../../../../domain/models/sudoku_difficulty.dart';
import '../../../core/theme/nona_colors.dart';
import '../../../core/theme/nona_typography.dart';
import '../game_view_model.dart';

/// Secuencia breve de victoria (650 ms) saltable al tocar y respetando disableAnimations.
class VictoryOverlayWidget extends StatefulWidget {
  const VictoryOverlayWidget({
    super.key,
    required this.difficulty,
    required this.elapsedSeconds,
    required this.mistakesCount,
    required this.outcome,
    required this.onGoHome,
    required this.onPlayAgain,
  });

  final SudokuDifficulty difficulty;
  final int elapsedSeconds;
  final int mistakesCount;
  final VictoryOutcome? outcome;
  final VoidCallback onGoHome;
  final VoidCallback onPlayAgain;

  @override
  State<VictoryOverlayWidget> createState() => _VictoryOverlayWidgetState();
}

class _VictoryOverlayWidgetState extends State<VictoryOverlayWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1.0;
    } else if (_controller.status == AnimationStatus.dismissed) {
      _controller.forward();
    }
  }

  void _skipAnimation() {
    if (_controller.value < 1.0) {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final xp = widget.outcome?.xpBreakdown;
    final unlocked = widget.outcome?.unlockedBadges ?? const [];

    final mins = (widget.elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (widget.elapsedSeconds % 60).toString().padLeft(2, '0');

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _skipAnimation,
      child: ColoredBox(
        color: scheme.scrim.withValues(alpha: 0.55),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final curved = CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeOutCubic,
                ).value;
                return Opacity(
                  opacity: curved,
                  child: Transform.scale(
                    scale: 0.94 + (0.06 * curved),
                    child: child,
                  ),
                );
              },
              child: Card(
                color: scheme.surfaceContainerHigh,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.emoji_events_rounded,
                        size: 44,
                        color: nona.notesAccent,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '¡Tablero resuelto!',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.difficulty.labelEs} · $mins:$secs · ${widget.mistakesCount} errores',
                        textAlign: TextAlign.center,
                        style: NonaTypography.tabularData(
                          color: scheme.onSurfaceVariant,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      if (xp != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: scheme.outlineVariant),
                          ),
                          child: Column(
                            children: [
                              _XpRow('EXP base', '+${xp.baseXp}'),
                              if (xp.perfectBonusXp > 0)
                                _XpRow(
                                  'Partida perfecta (+35%)',
                                  '+${xp.perfectBonusXp}',
                                ),
                              if (xp.dailyBonusXp > 0)
                                _XpRow('Desafío diario', '+${xp.dailyBonusXp}'),
                              const Divider(height: 14),
                              _XpRow(
                                'Total ganado',
                                '+${xp.totalXp} EXP',
                                highlightColor: scheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (widget.outcome?.leveledUp == true) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '¡Subiste a Nivel ${widget.outcome!.newLevel}!',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: scheme.primary),
                          ),
                        ),
                      ],
                      if (unlocked.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Insignias nuevas: ${unlocked.map((b) => b.titleEs).join(', ')}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: nona.notesAccent),
                        ),
                      ],
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: widget.onGoHome,
                              child: const Text('Inicio'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton(
                              onPressed: widget.onPlayAgain,
                              child: const Text('Otra partida'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _XpRow extends StatelessWidget {
  const _XpRow(this.label, this.value, {this.highlightColor});

  final String label;
  final String value;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: highlightColor ?? scheme.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: NonaTypography.tabularData(
              color: highlightColor ?? scheme.onSurface,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
