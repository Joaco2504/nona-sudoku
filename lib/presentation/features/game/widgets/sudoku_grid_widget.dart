import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../data/models/app_preferences.dart';
import '../../../../domain/models/sudoku_board.dart';
import '../../../../domain/models/sudoku_hint.dart';
import '../../../core/theme/nona_colors.dart';
import '../../../core/theme/nona_typography.dart';

/// Grilla 9x9 "Pizarra de Estudio" con líneas internas 0.75 dp, bloques 2 dp,
/// notas 3x3 estrictas, foco en 3 niveles y animaciones recalibradas.
class SudokuGridWidget extends StatefulWidget {
  const SudokuGridWidget({
    super.key,
    required this.board,
    required this.preferences,
    required this.notesMode,
    required this.isPaused,
    required this.selectedCellIndex,
    required this.conflictIndices,
    required this.activeHint,
    required this.errorCellIndex,
    required this.errorEventNonce,
    required this.comboCellIndices,
    required this.comboEventNonce,
    required this.onCellTap,
  });

  final SudokuBoard board;
  final AppPreferences preferences;
  final bool notesMode;
  final bool isPaused;
  final int? selectedCellIndex;
  final List<int> conflictIndices;
  final SudokuHint? activeHint;
  final int? errorCellIndex;
  final int errorEventNonce;
  final List<int> comboCellIndices;
  final int comboEventNonce;
  final ValueChanged<int> onCellTap;

  @override
  State<SudokuGridWidget> createState() => _SudokuGridWidgetState();
}

class _SudokuGridWidgetState extends State<SudokuGridWidget>
    with TickerProviderStateMixin {
  late final AnimationController _shakeController;
  late final AnimationController _comboController;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _comboController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
  }

  @override
  void didUpdateWidget(covariant SudokuGridWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    if (widget.errorEventNonce != oldWidget.errorEventNonce &&
        widget.errorCellIndex != null) {
      if (disableAnimations) {
        _shakeController.value = 0;
      } else {
        _shakeController.forward(from: 0);
      }
    }

    if (widget.comboEventNonce != oldWidget.comboEventNonce &&
        widget.comboCellIndices.isNotEmpty) {
      if (disableAnimations) {
        _comboController.value = 0;
      } else {
        _comboController.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _comboController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final selectedIndex = widget.selectedCellIndex;
    final selectedCell =
        selectedIndex != null ? widget.board.cellAt(selectedIndex) : null;
    final selectedValue =
        selectedCell != null && selectedCell.value != 0 ? selectedCell.value : null;
    final conflictsSet = widget.conflictIndices.toSet();
    final comboSet = widget.comboCellIndices.toSet();
    final hintSupportSet =
        widget.activeHint?.supportCellIndices.toSet() ?? const <int>{};

    return Container(
      decoration: BoxDecoration(
        color: nona.boardBackground,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: widget.notesMode ? nona.notesAccent : nona.gridBlockLine,
          width: 2,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final cellExtent = constraints.maxWidth / 9;
            final digitFontSize = (cellExtent * 0.58).clamp(14.0, 32.0);
            final noteFontSize = (cellExtent * 0.25).clamp(7.0, 14.0);

            return Column(
              children: List.generate(9, (row) {
                return Expanded(
                  child: Row(
                    children: List.generate(9, (col) {
                      final index = row * 9 + col;
                      final cell = widget.board.cellAt(index);
                      final isSelected = selectedIndex == index;
                      final isPeer =
                          widget.preferences.highlightPeers &&
                          selectedCell != null &&
                          !isSelected &&
                          (cell.row == selectedCell.row ||
                              cell.col == selectedCell.col ||
                              cell.box == selectedCell.box);
                      final isSameDigit =
                          widget.preferences.highlightSameDigits &&
                          selectedValue != null &&
                          !isSelected &&
                          cell.value == selectedValue;
                      final isConflict = conflictsSet.contains(index);
                      final isWrongVsSolution =
                          widget.preferences.autoCheckErrors &&
                          !cell.isGiven &&
                          cell.value != 0 &&
                          cell.value != widget.board.solutionAt(index);
                      final isLogicalErrorOnly =
                          isWrongVsSolution && !isConflict;
                      final isHintTarget =
                          widget.activeHint?.cellIndex == index;
                      final isHintSupport = hintSupportSet.contains(index);

                      Color bg = nona.boardBackground;
                      if (isConflict) {
                        bg = scheme.errorContainer;
                      } else if (isSelected) {
                        bg = widget.notesMode
                            ? nona.notesAccentContainer
                            : nona.selectedCellFill;
                      } else if (isHintTarget) {
                        bg = nona.notesAccentContainer;
                      } else if (isSameDigit) {
                        bg = nona.matchingDigitHighlight;
                      } else if (isHintSupport) {
                        bg = nona.notesAccentContainer.withValues(alpha: 0.45);
                      } else if (isPeer) {
                        bg = nona.peerHighlight;
                      }

                      final Color textColor;
                      if (isConflict) {
                        textColor = scheme.error;
                      } else if (cell.isGiven) {
                        textColor = nona.givenDigit;
                      } else {
                        textColor = nona.userDigit;
                      }

                      final rightBorderWidth =
                          (col == 2 || col == 5)
                              ? 2.0
                              : (col == 8 ? 0.0 : 0.75);
                      final bottomBorderWidth =
                          (row == 2 || row == 5)
                              ? 2.0
                              : (row == 8 ? 0.0 : 0.75);

                      final rightBorderColor =
                          (col == 2 || col == 5)
                              ? nona.gridBlockLine
                              : nona.gridHairline;
                      final bottomBorderColor =
                          (row == 2 || row == 5)
                              ? nona.gridBlockLine
                              : nona.gridHairline;

                      final isShakingTarget =
                          widget.errorCellIndex == index && !disableAnimations;
                      final isComboTarget =
                          comboSet.contains(index) && !disableAnimations;
                      final comboOrder = isComboTarget
                          ? widget.comboCellIndices.indexOf(index)
                          : -1;

                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => widget.onCellTap(index),
                          child: AnimatedBuilder(
                            animation: Listenable.merge([
                              _shakeController,
                              _comboController,
                            ]),
                            builder: (context, child) {
                              var dx = 0.0;
                              if (isShakingTarget &&
                                  _shakeController.isAnimating) {
                                final t = _shakeController.value;
                                dx = math.sin(t * math.pi * 6) * (1 - t) * 7.5;
                              }

                              var comboOverlayAlpha = 0.0;
                              var comboScale = 1.0;
                              if (isComboTarget &&
                                  _comboController.isAnimating &&
                                  comboOrder >= 0) {
                                final elapsedMs = _comboController.value * 550.0;
                                final startMs =
                                    (comboOrder * 45.0).clamp(0.0, 360.0);
                                final localT =
                                    ((elapsedMs - startMs) / 190.0)
                                        .clamp(0.0, 1.0);
                                final pulse = math.sin(localT * math.pi);
                                comboOverlayAlpha = pulse * 0.42;
                                comboScale = 1.0 + (pulse * 0.14);
                              }

                              return Transform.translate(
                                offset: Offset(dx, 0),
                                child: AnimatedContainer(
                                  duration: disableAnimations
                                      ? Duration.zero
                                      : const Duration(milliseconds: 220),
                                  curve: Curves.easeOutCubic,
                                  decoration: BoxDecoration(
                                    color: comboOverlayAlpha > 0
                                        ? Color.alphaBlend(
                                            nona.success.withValues(
                                              alpha: comboOverlayAlpha,
                                            ),
                                            bg,
                                          )
                                        : bg,
                                    border: Border(
                                      right: rightBorderWidth > 0
                                          ? BorderSide(
                                              color: rightBorderColor,
                                              width: rightBorderWidth,
                                            )
                                          : BorderSide.none,
                                      bottom: bottomBorderWidth > 0
                                          ? BorderSide(
                                              color: bottomBorderColor,
                                              width: bottomBorderWidth,
                                            )
                                          : BorderSide.none,
                                    ),
                                  ),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      if (isSelected)
                                        DecoratedBox(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: widget.notesMode
                                                  ? nona.notesAccent
                                                  : nona.selectedCellBorder,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      if (comboScale != 1.0)
                                        Transform.scale(
                                          scale: comboScale,
                                          child: child,
                                        )
                                      else
                                        child!,
                                      if (isLogicalErrorOnly && !widget.isPaused)
                                        Positioned(
                                          top: 3,
                                          right: 3,
                                          child: Container(
                                            width: 6.5,
                                            height: 6.5,
                                            decoration: BoxDecoration(
                                              color: scheme.error,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            child: widget.isPaused
                                ? const SizedBox.shrink()
                                : (cell.isFilled
                                    ? Center(
                                        child: Text(
                                          '${cell.value}',
                                          style: NonaTypography.boardDigit(
                                            color: textColor,
                                            fontSize: digitFontSize,
                                            fontWeight: cell.isGiven
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                          ),
                                        ),
                                      )
                                    : _NotesSubgrid(
                                        notesMask: cell.notesMask,
                                        color: widget.notesMode
                                            ? nona.notesAccentText
                                            : nona.notesDigit,
                                        fontSize: noteFontSize,
                                      )),
                          ),
                        ),
                      );
                    }),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}

class _NotesSubgrid extends StatelessWidget {
  const _NotesSubgrid({
    required this.notesMask,
    required this.color,
    required this.fontSize,
  });

  final int notesMask;
  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    if (notesMask == 0) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(2),
      child: Column(
        children: List.generate(3, (r) {
          return Expanded(
            child: Row(
              children: List.generate(3, (c) {
                final digit = r * 3 + c + 1;
                final active = (notesMask & (1 << (digit - 1))) != 0;
                return Expanded(
                  child: Center(
                    child: active
                        ? FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '$digit',
                              textScaler: TextScaler.noScaling,
                              style: NonaTypography.boardNote(
                                color: color,
                                fontSize: fontSize,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }
}
