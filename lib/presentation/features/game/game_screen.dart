import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/sudoku_game_state.dart';
import '../../core/app_controller.dart';
import '../../core/theme/nona_colors.dart';
import '../../core/theme/nona_typography.dart';
import 'game_view_model.dart';
import 'widgets/game_keypad_widget.dart';
import 'widgets/sudoku_grid_widget.dart';
import 'widgets/victory_overlay_widget.dart';

/// Vista Tablero 9x9: viewport vertical completo sin scroll ni banner publicitario.
class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  GameViewModel? _viewModel;

  @override
  void initState() {
    super.initState();
    _initViewModel();
  }

  void _initViewModel() {
    final active = widget.controller.activeGame;
    if (active == null) return;
    _viewModel = GameViewModel(
      controller: widget.controller,
      gameId: active.gameId,
      initialState: active.state,
    );
  }

  @override
  void dispose() {
    _viewModel?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = _viewModel;
    if (vm == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Partida')),
        body: Center(
          child: FilledButton(
            onPressed: () => context.go('/home'),
            child: const Text('Volver al inicio'),
          ),
        ),
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        await vm.saveBeforeExit();
        if (context.mounted) {
          context.go('/home');
        }
      },
      child: ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final state = vm.state;
          final prefs = vm.preferences;
          final scheme = Theme.of(context).colorScheme;
          final nona = Theme.of(context).extension<NonaColors>()!;

          final mins = (state.elapsedSeconds ~/ 60).toString().padLeft(2, '0');
          final secs = (state.elapsedSeconds % 60).toString().padLeft(2, '0');

          return Scaffold(
            body: Stack(
              children: [
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
                    child: Column(
                      children: [
                        // Barra superior compacta (48 dp)
                        SizedBox(
                          height: 48,
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () async {
                                  await vm.saveBeforeExit();
                                  if (context.mounted) {
                                    context.go('/home');
                                  }
                                },
                                icon: const Icon(Icons.arrow_back_rounded),
                                tooltip: 'Volver',
                              ),
                              Expanded(
                                child: Text(
                                  '${state.mode == GameMode.daily ? 'Diario · ' : ''}${state.difficulty.labelEs}',
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                              if (prefs.mistakeLimitEnabled)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: state.mistakesCount > 0
                                        ? scheme.errorContainer
                                        : scheme.surfaceContainerLow,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '${state.mistakesCount}/${state.config.maxMistakes}',
                                    style: NonaTypography.tabularData(
                                      color: state.mistakesCount > 0
                                          ? scheme.error
                                          : scheme.onSurfaceVariant,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              if (prefs.showTimer) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '$mins:$secs',
                                  style: NonaTypography.tabularData(
                                    color: scheme.onSurface,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                              IconButton(
                                onPressed: vm.togglePause,
                                icon: Icon(
                                  vm.isPaused
                                      ? Icons.play_arrow_rounded
                                      : Icons.pause_rounded,
                                ),
                                tooltip: vm.isPaused ? 'Reanudar' : 'Pausar',
                              ),
                              IconButton(
                                onPressed: () => context.push('/settings'),
                                icon: const Icon(Icons.settings_outlined),
                                tooltip: 'Configuración',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Tablero 9x9 acotado para viewport completo sin scroll
                        Expanded(
                          child: Center(
                            child: AspectRatio(
                              aspectRatio: 1,
                              child: SudokuGridWidget(
                                board: state.board,
                                preferences: prefs,
                                notesMode: vm.notesMode,
                                isPaused: vm.isPaused,
                                selectedCellIndex: vm.selectedCellIndex,
                                conflictIndices: vm.conflictIndices,
                                activeHint: vm.activeHint,
                                errorCellIndex: vm.errorCellIndex,
                                errorEventNonce: vm.errorEventNonce,
                                comboCellIndices: vm.comboCellIndices,
                                comboEventNonce: vm.comboEventNonce,
                                onCellTap: vm.selectCell,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Tarjeta inline de pista educativa o indicador inequívoco de Modo Notas
                        _InlineContextStrip(
                          vm: vm,
                          nona: nona,
                        ),
                        const SizedBox(height: 8),
                        // Barra de herramientas (4 acciones >=48 dp)
                        _ToolbarRow(
                          vm: vm,
                          onHintTap: () => _handleHintTap(context, vm),
                        ),
                        const SizedBox(height: 8),
                        // Teclado numérico 5+4 con contador restante
                        GameKeypadWidget(
                          remainingCounts: state.board.remainingCounts,
                          showRemainingCounter: prefs.showRemainingCounter,
                          notesMode: vm.notesMode,
                          lockedDigit: vm.lockedDigit,
                          onDigitTap: vm.tapKeypadDigit,
                        ),
                      ],
                    ),
                  ),
                ),
                if (vm.isPaused)
                  _PauseOverlay(
                    onResume: vm.togglePause,
                    onExit: () async {
                      await vm.saveBeforeExit();
                      if (context.mounted) context.go('/home');
                    },
                  ),
                if (state.status == GameStatus.won)
                  VictoryOverlayWidget(
                    difficulty: state.difficulty,
                    elapsedSeconds: state.elapsedSeconds,
                    mistakesCount: state.mistakesCount,
                    outcome: vm.victoryOutcome,
                    onGoHome: () => context.go('/home'),
                    onPlayAgain: () async {
                      final next = await widget.controller.startClassicGame(
                        state.difficulty,
                      );
                      if (!mounted) return;
                      vm.dispose();
                      setState(() {
                        _viewModel = GameViewModel(
                          controller: widget.controller,
                          gameId: next.gameId,
                          initialState: next.state,
                        );
                      });
                    },
                  ),
                if (state.status == GameStatus.lost)
                  _GameOverOverlay(
                    onRetry: () async {
                      final next = await widget.controller.startClassicGame(
                        state.difficulty,
                      );
                      if (!mounted) return;
                      vm.dispose();
                      setState(() {
                        _viewModel = GameViewModel(
                          controller: widget.controller,
                          gameId: next.gameId,
                          initialState: next.state,
                        );
                      });
                    },
                    onGoHome: () => context.go('/home'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _handleHintTap(BuildContext context, GameViewModel vm) async {
    if (vm.state.hasFreeHintAvailable) {
      vm.applyHint(viaRewardedAd: false);
      return;
    }

    if (widget.controller.isAdFree) {
      vm.applyHint(viaRewardedAd: true);
      return;
    }

    final watchAd = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pista extra'),
        content: const Text(
          'Ya usaste tu pista gratuita de esta partida. ¿Querés ver un anuncio bonificado para desbloquear una pista educativa adicional?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.of(ctx).pop(true),
            icon: const Icon(Icons.play_circle_outline_rounded),
            label: const Text('Ver anuncio'),
          ),
        ],
      ),
    );

    if (watchAd == true && mounted) {
      vm.applyHint(viaRewardedAd: true);
    }
  }
}

class _InlineContextStrip extends StatelessWidget {
  const _InlineContextStrip({required this.vm, required this.nona});

  final GameViewModel vm;
  final NonaColors nona;

  @override
  Widget build(BuildContext context) {
    final hint = vm.activeHint;
    if (hint != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: nona.notesAccentContainer,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: nona.notesAccent),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lightbulb_rounded, size: 18, color: nona.notesAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hint.titleEs,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: nona.notesAccent,
                    ),
                  ),
                  Text(
                    hint.explanationEs,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: vm.clearActiveHint,
              icon: Icon(Icons.close, size: 18, color: nona.notesAccent),
              visualDensity: VisualDensity.compact,
              tooltip: 'Cerrar pista',
            ),
          ],
        ),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return AnimatedContainer(
      duration: disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 160),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: vm.notesMode
            ? nona.notesAccentContainer
            : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: vm.notesMode ? nona.notesAccent : scheme.outlineVariant,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            vm.notesMode ? Icons.edit_note_rounded : Icons.edit_outlined,
            size: 16,
            color: vm.notesMode ? nona.notesAccent : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              vm.notesMode
                  ? 'MODO NOTAS ACTIVO · Anotando candidatos 3x3'
                  : (vm.preferences.isDigitFirst
                      ? 'Entrada: Dígito primero'
                      : 'Entrada: Celda primero'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: vm.notesMode ? nona.notesAccent : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarRow extends StatelessWidget {
  const _ToolbarRow({required this.vm, required this.onHintTap});

  final GameViewModel vm;
  final VoidCallback onHintTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final freeHint = vm.state.hasFreeHintAvailable;

    return Row(
      children: [
        Expanded(
          child: _ToolbarActionButton(
            icon: Icons.undo_rounded,
            label: 'Deshacer',
            enabled: vm.state.canUndo,
            onTap: vm.undo,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ToolbarActionButton(
            icon: Icons.backspace_outlined,
            label: 'Borrar',
            enabled: vm.selectedCellIndex != null,
            onTap: vm.eraseSelectedCell,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ToolbarActionButton(
            icon: Icons.edit_note_rounded,
            label: vm.notesMode ? 'Notas ON' : 'Notas',
            active: vm.notesMode,
            activeFill: nona.notesAccentContainer,
            activeForeground: nona.notesAccent,
            onTap: vm.toggleNotesMode,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ToolbarActionButton(
            icon: freeHint
                ? Icons.lightbulb_outline_rounded
                : Icons.ondemand_video_outlined,
            label: freeHint ? 'Pista (1)' : 'Pista +',
            active: freeHint,
            activeFill: scheme.primaryContainer,
            activeForeground: scheme.primary,
            onTap: onHintTap,
          ),
        ),
      ],
    );
  }
}

class _ToolbarActionButton extends StatelessWidget {
  const _ToolbarActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.active = false,
    this.activeFill,
    this.activeForeground,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final bool active;
  final Color? activeFill;
  final Color? activeForeground;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final fg = !enabled
        ? scheme.onSurface.withValues(alpha: 0.35)
        : (active ? (activeForeground ?? scheme.primary) : scheme.onSurface);
    final bg = active
        ? (activeFill ?? scheme.primaryContainer)
        : scheme.surfaceContainerLow;

    return SizedBox(
      height: 48,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 140),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: active
                    ? (activeForeground ?? scheme.primary)
                    : scheme.outlineVariant,
                width: active ? 1.5 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 19, color: fg),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: fg,
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PauseOverlay extends StatelessWidget {
  const _PauseOverlay({required this.onResume, required this.onExit});

  final VoidCallback onResume;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.scrim.withValues(alpha: 0.6),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Partida en pausa',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'El tablero queda oculto para preservar tu tiempo.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: onResume,
                    child: const Text('Reanudar'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: onExit,
                    child: const Text('Guardar y salir'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GameOverOverlay extends StatelessWidget {
  const _GameOverOverlay({required this.onRetry, required this.onGoHome});

  final VoidCallback onRetry;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.scrim.withValues(alpha: 0.6),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.error_outline_rounded, size: 42, color: scheme.error),
                  const SizedBox(height: 10),
                  Text(
                    'Límite de 3 errores',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Alcanzaste el límite de errores en esta partida. Podés intentar un tablero nuevo o ajustar esta regla en Configuración.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: onRetry,
                    child: const Text('Nueva partida'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: onGoHome,
                    child: const Text('Volver a Inicio'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
