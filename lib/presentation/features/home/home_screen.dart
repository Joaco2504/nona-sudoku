import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/sudoku_difficulty.dart';
import '../../core/app_controller.dart';
import '../../core/theme/nona_colors.dart';
import '../../core/theme/nona_typography.dart';
import '../../core/widgets/subscription_sheet.dart';

/// Vista Inicio: Desafío diario y Continuar/Nueva partida como focos principales,
/// selector de dificultades con barra de nivel y EXP base visible, franja compacta
/// de suscripción y banner fijo inferior (desaparece al jugar).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final active = controller.activeGame;
    final loginBonus = controller.todayLoginBonus;
    final now = DateTime.now();
    final todayKey =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    final todayCompleted = controller.dailyCompletions.any(
      (d) => d.challengeDate == todayKey,
    );

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            children: [
              if (loginBonus != null && loginBonus.claimedToday) ...[
                _DailyLoginBanner(
                  streak: loginBonus.streak,
                  awardedXp: loginBonus.awardedXp,
                  onDismiss: controller.dismissLoginBonusBanner,
                ),
                const SizedBox(height: 14),
              ],
              _DailyChallengeCard(
                today: now,
                completedToday: todayCompleted,
                onPlayDaily: () async {
                  await controller.startDailyGame(now);
                  if (context.mounted) {
                    await context.push('/game');
                  }
                },
              ),
              const SizedBox(height: 16),
              if (active != null) ...[
                _ContinueGameCard(
                  difficultyLabel: active.state.difficulty.labelEs,
                  elapsedSeconds: active.state.elapsedSeconds,
                  emptyCells: active.state.board.emptyCellsCount,
                  isDaily: active.state.mode.id == 'daily',
                  onContinue: () => context.push('/game'),
                ),
                const SizedBox(height: 12),
              ],
              _ClassicPlayHeroCard(
                hasActiveGame: active != null,
                onNewGame: () => _openDifficultyPicker(context),
              ),
              if (!controller.isAdFree) ...[
                const SizedBox(height: 16),
                _CompactRemoveAdsStrip(
                  scheme: scheme,
                  nona: nona,
                  onTap: () => showSubscriptionSheet(
                    context,
                    isAdFree: controller.isAdFree,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!controller.isAdFree) _HomeBannerSlot(controller: controller),
      ],
    );
  }

  Future<void> _openDifficultyPicker(BuildContext context) async {
    final progress = controller.levelProgress;
    final playerLevel = progress.level;
    final currentXp = progress.xpTotal;
    final ratio = progress.xpRequiredForNext <= 0
        ? 1.0
        : (progress.xpIntoLevel / progress.xpRequiredForNext).clamp(0.0, 1.0);

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) {
        final scheme = Theme.of(ctx).colorScheme;
        final nona = Theme.of(ctx).extension<NonaColors>()!;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Elegir dificultad',
                        style: Theme.of(ctx).textTheme.headlineSmall,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Nv. $playerLevel',
                        style: NonaTypography.tabularData(
                          color: scheme.primary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 7,
                    backgroundColor: scheme.surfaceContainerLow,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${progress.rankTitleEs} · ${progress.xpIntoLevel} / ${progress.xpRequiredForNext} EXP para Nivel ${playerLevel + 1}',
                  style: NonaTypography.tabularData(
                    color: scheme.onSurfaceVariant,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 14),
                for (final diff in SudokuDifficulty.values) ...[
                  _DifficultyOptionTile(
                    difficulty: diff,
                    unlocked: controller.isDifficultyUnlocked(diff),
                    unlockedByMediumMastery:
                        playerLevel < diff.requiredLevel &&
                        controller.hasZeroMistakeMediumWin &&
                        (diff == SudokuDifficulty.hard ||
                            diff == SudokuDifficulty.expert),
                    onTap: () async {
                      final unlocked = controller.isDifficultyUnlocked(diff);
                      if (!unlocked) {
                        final neededTotal = controller.progressionEngine
                            .totalXpForLevel(diff.requiredLevel);
                        final missing = (neededTotal - currentXp).clamp(0, 999999);
                        final mediumHint =
                            (diff == SudokuDifficulty.hard ||
                                    diff == SudokuDifficulty.expert)
                                ? ' o ganando 1 partida sin errores en Medio'
                                : '';
                        Navigator.of(ctx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${diff.labelEs} se desbloquea en Nivel ${diff.requiredLevel} (te faltan $missing EXP)$mediumHint.',
                            ),
                          ),
                        );
                        return;
                      }
                      Navigator.of(ctx).pop();
                      await controller.startClassicGame(diff);
                      if (context.mounted) {
                        await context.push('/game');
                      }
                    },
                    nona: nona,
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DailyLoginBanner extends StatelessWidget {
  const _DailyLoginBanner({
    required this.streak,
    required this.awardedXp,
    required this.onDismiss,
  });

  final int streak;
  final int awardedXp;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final nona = Theme.of(context).extension<NonaColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: nona.notesAccentContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            color: nona.notesAccentText,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Día $streak de conexión · +$awardedXp EXP',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: nona.notesAccentText,
              ),
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: Icon(Icons.close, color: nona.notesAccentText),
            tooltip: 'Cerrar',
          ),
        ],
      ),
    );
  }
}

class _DailyChallengeCard extends StatelessWidget {
  const _DailyChallengeCard({
    required this.today,
    required this.completedToday,
    required this.onPlayDaily,
  });

  final DateTime today;
  final bool completedToday;
  final VoidCallback onPlayDaily;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    const months = [
      'ene',
      'feb',
      'mar',
      'abr',
      'may',
      'jun',
      'jul',
      'ago',
      'sep',
      'oct',
      'nov',
      'dic',
    ];
    final dateLabel = '${today.day} ${months[today.month - 1]} ${today.year}';

    return Material(
      color: scheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPlayDaily,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: completedToday
                      ? nona.success.withValues(alpha: 0.16)
                      : nona.notesAccentContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  completedToday
                      ? Icons.emoji_events_rounded
                      : Icons.calendar_today_rounded,
                  size: 26,
                  color: completedToday ? nona.success : nona.notesAccentText,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Desafío diario',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      completedToday
                          ? '$dateLabel · Completado (+40 EXP)'
                          : '$dateLabel · Disponible desde Nv. 1',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              FilledButton.tonal(
                onPressed: onPlayDaily,
                child: Text(completedToday ? 'Ver' : 'Jugar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContinueGameCard extends StatelessWidget {
  const _ContinueGameCard({
    required this.difficultyLabel,
    required this.elapsedSeconds,
    required this.emptyCells,
    required this.isDaily,
    required this.onContinue,
  });

  final String difficultyLabel;
  final int elapsedSeconds;
  final int emptyCells;
  final bool isDaily;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final mins = (elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (elapsedSeconds % 60).toString().padLeft(2, '0');

    return Material(
      color: scheme.primaryContainer,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onContinue,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(
                Icons.play_circle_filled_rounded,
                size: 44,
                color: scheme.primary,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Continuar partida',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${isDaily ? 'Diario · ' : ''}$difficultyLabel · $mins:$secs · $emptyCells vacías',
                      style: NonaTypography.tabularData(
                        color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: scheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClassicPlayHeroCard extends StatelessWidget {
  const _ClassicPlayHeroCard({
    required this.hasActiveGame,
    required this.onNewGame,
  });

  final bool hasActiveGame;
  final VoidCallback onNewGame;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (hasActiveGame) {
      return SizedBox(
        height: 54,
        child: FilledButton.icon(
          onPressed: onNewGame,
          icon: const Icon(Icons.grid_on_rounded),
          label: const Text('Nueva partida'),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Modo Clásico 9x9',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            '6 dificultades con solución única comprobada y notas 3x3.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 54,
            child: FilledButton.icon(
              onPressed: onNewGame,
              icon: const Icon(Icons.grid_on_rounded),
              label: const Text('Nueva partida'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactRemoveAdsStrip extends StatelessWidget {
  const _CompactRemoveAdsStrip({
    required this.scheme,
    required this.nona,
    required this.onTap,
  });

  final ColorScheme scheme;
  final NonaColors nona;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: scheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(
                Icons.workspace_premium_outlined,
                size: 18,
                color: nona.notesAccentText,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Quitar anuncios · 5 USD/mes o 50 USD/año',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DifficultyOptionTile extends StatelessWidget {
  const _DifficultyOptionTile({
    required this.difficulty,
    required this.unlocked,
    required this.unlockedByMediumMastery,
    required this.onTap,
    required this.nona,
  });

  final SudokuDifficulty difficulty;
  final bool unlocked;
  final bool unlockedByMediumMastery;
  final VoidCallback onTap;
  final NonaColors nona;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: unlocked ? scheme.surface : nona.lockedSurface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 54),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Icon(
                unlocked ? Icons.grid_4x4_rounded : Icons.lock_outline_rounded,
                size: 20,
                color: unlocked ? scheme.primary : nona.lockedContent,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      difficulty.labelEs,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: unlocked ? scheme.onSurface : nona.lockedContent,
                      ),
                    ),
                    if (unlockedByMediumMastery)
                      Text(
                        'Desbloqueado por Medio sin errores',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: nona.success,
                          fontSize: 10.5,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '+${difficulty.winXp} EXP',
                style: NonaTypography.tabularData(
                  color: unlocked ? scheme.primary : nona.lockedContent,
                  fontSize: 13,
                ),
              ),
              if (!unlocked) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Nivel ${difficulty.requiredLevel}',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: nona.lockedContent,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Contenedor fijo inferior reservado exclusivamente para el banner en Inicio.
class _HomeBannerSlot extends StatelessWidget {
  const _HomeBannerSlot({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final banner = controller.activeBanner;

    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: InkWell(
        onTap: banner != null
            ? () => controller.trackBannerClick(banner.campaignId)
            : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.campaign_outlined,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  banner != null
                      ? banner.title
                      : 'Espacio de banner (solo en Inicio · desaparece al jugar)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
