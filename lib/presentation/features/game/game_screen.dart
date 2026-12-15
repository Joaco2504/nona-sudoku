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
  Timer? _victoryRevealTimer;
  bool _victorySheetVisible = false;
  GameStatus? _lastObservedStatus;

  @override
  void initState() {
    super.initState();
    _initViewModel();
  }

  void _initViewModel() {
    final active = widget.controller.activeGame;
    if (active == null) return;
    _bindViewModel(
      GameViewModel(
        controller: widget.controller,
        gameId: active.gameId,
        initialState: active.state,
      ),
    );
  }

  void _bindViewModel(GameViewModel vm) {
    _victoryRevealTimer?.cancel();
    _viewModel?.removeListener(_onViewModelChanged);
    _viewModel?.dispose();
    _viewModel = vm;
    _victorySheetVisible = vm.state.status == GameStatus.won;
    _lastObservedStatus = vm.state.status;
    vm.addListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    final vm = _viewModel;
    if (vm == null || !mounted) return;
    final status = vm.state.status;

    if (status == GameStatus.won && _lastObservedStatus != GameStatus.won) {
      _lastObservedStatus = status;
      _victoryRevealTimer?.cancel();
      if (MediaQuery.disableAnimationsOf(context)) {
        setState(() => _victorySheetVisible = true);
      } else {
        setState(() => _victorySheetVisible = false);
        _victoryRevealTimer = Timer(const Duration(milliseconds: 650), () {
          if (mounted) {
            setState(() => _victorySheetVisible = true);
          }
        });
      }
    } else if (status != GameStatus.won && _lastObservedStatus == GameStatus.won) {
      _lastObservedStatus = status;
      _victoryRevealTimer?.cancel();
      if (_victorySheetVisible) {
        setState(() => _victorySheetVisible = false);
      }
    } else {
      _lastObservedStatus = status;
    }
  }

  void _skipVictoryWait() {
    if (_victorySheetVisible) return;
    _victoryRevealTimer?.cancel();
    setState(() => _victorySheetVisible = true);
  }

  @override
  void dispose() {
    _victoryRevealTimer?.cancel();
    _viewModel?.removeListener(_onViewModelChanged);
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
        if (didPop || vm.isPaused) return;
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
                        // Barra superior compacta (48 dp) sin Configuración para despejar el header
                        SizedBox(
                          height: 48,
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: vm.isPaused
                                    ? null
                                    : () async {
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
                        // Tarjeta inline de pista educativa o píldora interactiva de modo de entrada / Notas
                        _InlineContextStrip(
                          vm: vm,
                          nona: nona,
                        ),
                        const SizedBox(height: 8),
                        // Barra de herramientas (4 acciones >=48 dp)
                        _ToolbarRow(
                          vm: vm,
                          isAdFree: widget.controller.isAdFree,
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
                    onOpenSettings: () => context.push('/settings'),
                    onRestart: () => _confirmRestart(context, vm),
                    onExit: () async {
                      await vm.saveBeforeExit();
                      if (context.mounted) context.go('/home');
                    },
                  ),
                if (state.status == GameStatus.won && !_victorySheetVisible)
                  Positioned.fill(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _skipVictoryWait,
                      child: const SizedBox.expand(),
                    ),
                  ),
                if (state.status == GameStatus.won && _victorySheetVisible)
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
                      setState(() {
                        _bindViewModel(
                          GameViewModel(
                            controller: widget.controller,
                            gameId: next.gameId,
                            initialState: next.state,
                          ),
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
                      setState(() {
                        _bindViewModel(
                          GameViewModel(
                            controller: widget.controller,
                            gameId: next.gameId,
                            initialState: next.state,
                          ),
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

  Future<void> _confirmRestart(BuildContext context, GameViewModel vm) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reiniciar partida'),
        content: const Text(
          'Se perderá el progreso actual de este tablero y el cronómetro volverá a cero. ¿Querés reiniciar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reiniciar'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await vm.restartGame();
    }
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
            icon: const Icon(Icons.ondemand_video_rounded),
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
            Icon(Icons.lightbulb_rounded, size: 18, color: nona.notesAccentText),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hint.titleEs,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: nona.notesAccentText,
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
              icon: Icon(Icons.close, size: 18, color: nona.notesAccentText),
              visualDensity: VisualDensity.compact,
              tooltip: 'Cerrar pista',
            ),
          ],
        ),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: vm.notesMode ? null : vm.toggleInputMode,
        child: AnimatedContainer(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: vm.notesMode
                ? nona.notesAccentContainer
                : scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(999),
            border: vm.notesMode ? Border.all(color: nona.notesAccent) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                vm.notesMode ? Icons.edit_note_rounded : Icons.touch_app_outlined,
                size: 16,
                color: vm.notesMode
                    ? nona.notesAccentText
                    : scheme.primary,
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
                    color: vm.notesMode
                        ? nona.notesAccentText
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (!vm.notesMode) ...[
                const SizedBox(width: 6),
                Icon(
                  Icons.swap_horiz_rounded,
                  size: 16,
                  color: scheme.primary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolbarRow extends StatelessWidget {
  const _ToolbarRow({
    required this.vm,
    required this.isAdFree,
    required this.onHintTap,
  });

  final GameViewModel vm;
  final bool isAdFree;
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
            label: 'Notas',
            badgeText: vm.notesMode ? 'ON' : 'OFF',
            badgeBg: nona.notesAccentContainer,
            badgeFg: nona.notesAccentText,
            badgeBorderColor: nona.notesAccent.withValues(alpha: 0.6),
            active: vm.notesMode,
            activeFill: nona.notesAccentContainer,
            activeForeground: nona.notesAccentText,
            activeBorderColor: nona.notesAccent,
            onTap: vm.toggleNotesMode,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _ToolbarActionButton(
            icon: freeHint
                ? Icons.lightbulb_outline_rounded
                : (isAdFree
                    ? Icons.lightbulb_outline_rounded
                    : Icons.ondemand_video_rounded),
            label: 'Pista',
            badgeText: freeHint ? '1' : null,
            badgeBg: scheme.primaryContainer,
            badgeFg: scheme.primary,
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
    this.activeBorderColor,
    this.badgeText,
    this.badgeBg,
    this.badgeFg,
    this.badgeBorderColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final bool active;
  final Color? activeFill;
  final Color? activeForeground;
  final Color? activeBorderColor;
  final String? badgeText;
  final Color? badgeBg;
  final Color? badgeFg;
  final Color? badgeBorderColor;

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
      height: 52,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
              border: active
                  ? Border.all(
                      color: activeBorderColor ?? activeForeground ?? scheme.primary,
                      width: 1.5,
                    )
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 18, color: fg),
                    if (badgeText != null) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBg ?? scheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(999),
                          border: badgeBorderColor != null
                              ? Border.all(color: badgeBorderColor!, width: 0.8)
                              : null,
                        ),
                        child: Text(
                          badgeText!,
                          style: NonaTypography.tabularData(
                            color: badgeFg ?? fg,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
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
  const _PauseOverlay({
    required this.onResume,
    required this.onOpenSettings,
    required this.onRestart,
    required this.onExit,
  });

  final VoidCallback onResume;
  final VoidCallback onOpenSettings;
  final VoidCallback onRestart;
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
            color: scheme.surfaceContainerHigh,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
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
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: onResume,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Reanudar'),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: onOpenSettings,
                    icon: const Icon(Icons.settings_outlined),
                    label: const Text('Configuración'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: onRestart,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Reiniciar partida'),
                  ),
                  const SizedBox(height: 6),
                  TextButton(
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
