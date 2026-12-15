import 'package:flutter/material.dart';

import '../../../core/theme/nona_colors.dart';
import '../../../core/theme/nona_typography.dart';

/// Teclado numérico 5+4 con área táctil >=48x52 dp y contador restante por dígito.
class GameKeypadWidget extends StatelessWidget {
  const GameKeypadWidget({
    super.key,
    required this.remainingCounts,
    required this.showRemainingCounter,
    required this.notesMode,
    required this.lockedDigit,
    required this.onDigitTap,
  });

  final Map<int, int> remainingCounts;
  final bool showRemainingCounter;
  final bool notesMode;
  final int? lockedDigit;
  final ValueChanged<int> onDigitTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 8.0;
        final keyWidth = ((constraints.maxWidth - gap * 4) / 5).clamp(48.0, 72.0);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var d = 1; d <= 5; d++) ...[
                  if (d > 1) const SizedBox(width: gap),
                  _KeypadKey(
                    digit: d,
                    remaining: remainingCounts[d] ?? 0,
                    showRemainingCounter: showRemainingCounter,
                    notesMode: notesMode,
                    isLocked: lockedDigit == d,
                    width: keyWidth,
                    onTap: () => onDigitTap(d),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var d = 6; d <= 9; d++) ...[
                  if (d > 6) const SizedBox(width: gap),
                  _KeypadKey(
                    digit: d,
                    remaining: remainingCounts[d] ?? 0,
                    showRemainingCounter: showRemainingCounter,
                    notesMode: notesMode,
                    isLocked: lockedDigit == d,
                    width: keyWidth,
                    onTap: () => onDigitTap(d),
                  ),
                ],
              ],
            ),
          ],
        );
      },
    );
  }
}

class _KeypadKey extends StatelessWidget {
  const _KeypadKey({
    required this.digit,
    required this.remaining,
    required this.showRemainingCounter,
    required this.notesMode,
    required this.isLocked,
    required this.width,
    required this.onTap,
  });

  final int digit;
  final int remaining;
  final bool showRemainingCounter;
  final bool notesMode;
  final bool isLocked;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isExhausted = !notesMode && remaining <= 0;

    final Color bgColor;
    final Color fgColor;
    final Color borderColor;

    if (isExhausted) {
      bgColor = nona.lockedSurface;
      fgColor = nona.lockedContent;
      borderColor = Colors.transparent;
    } else if (notesMode) {
      bgColor = isLocked
          ? nona.notesAccentContainer
          : scheme.surfaceContainerLow;
      fgColor = nona.notesAccentText;
      borderColor = isLocked
          ? nona.notesAccent
          : nona.notesAccent.withValues(alpha: 0.45);
    } else if (isLocked) {
      bgColor = scheme.primaryContainer;
      fgColor = scheme.primary;
      borderColor = scheme.primary;
    } else {
      bgColor = scheme.surfaceContainerLow;
      fgColor = scheme.onSurface;
      borderColor = Colors.transparent;
    }

    return SizedBox(
      width: width,
      height: 52,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: isExhausted ? null : onTap,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
              border: borderColor == Colors.transparent
                  ? null
                  : Border.all(
                      color: borderColor,
                      width: isLocked ? 2 : 1,
                    ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$digit',
                  style: NonaTypography.boardDigit(
                    color: fgColor,
                    fontSize: showRemainingCounter ? 20 : 22,
                  ),
                ),
                if (showRemainingCounter)
                  Text(
                    '$remaining',
                    style: NonaTypography.tabularData(
                      color: isExhausted
                          ? nona.lockedContent
                          : scheme.onSurfaceVariant,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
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
