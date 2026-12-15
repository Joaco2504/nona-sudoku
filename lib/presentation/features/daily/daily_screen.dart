import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../data/local/nona_database.dart';
import '../../core/app_controller.dart';
import '../../core/theme/nona_colors.dart';
import '../../core/theme/nona_typography.dart';

/// Vista Desafíos diarios: trofeo mensual en 3 estados + calendario navegable + botón Jugar/Reanudar.
class DailyScreen extends StatefulWidget {
  const DailyScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<DailyScreen> createState() => _DailyScreenState();
}

class _DailyScreenState extends State<DailyScreen> {
  late DateTime _displayedMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _displayedMonth = DateTime(now.year, now.month);
    _selectedDate = DateTime(now.year, now.month, now.day);
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentMonth = DateTime(now.year, now.month);
    final canGoNext = _displayedMonth.isBefore(currentMonth);

    final completionsByDate = <String, LocalDailyCompletion>{
      for (final d in widget.controller.dailyCompletions) d.challengeDate: d,
    };

    final daysInMonth = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + 1,
      0,
    ).day;

    var completedInMonth = 0;
    for (var day = 1; day <= daysInMonth; day++) {
      final key = _formatDate(
        DateTime(_displayedMonth.year, _displayedMonth.month, day),
      );
      if (completionsByDate.containsKey(key)) {
        completedInMonth++;
      }
    }

    final selectedKey = _formatDate(_selectedDate);
    final selectedCompletion = completionsByDate[selectedKey];
    final isSelectedActiveInProgress =
        widget.controller.activeGame?.gameId == 'daily_$selectedKey';

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
      children: [
        _MonthlyTrophyCard(
          monthDate: _displayedMonth,
          completedDays: completedInMonth,
          totalDays: daysInMonth,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _displayedMonth = DateTime(
                            _displayedMonth.year,
                            _displayedMonth.month - 1,
                          );
                          _selectedDate = DateTime(
                            _displayedMonth.year,
                            _displayedMonth.month,
                            1,
                          );
                        });
                      },
                      icon: const Icon(Icons.chevron_left_rounded),
                      tooltip: 'Mes anterior',
                    ),
                    Expanded(
                      child: Text(
                        _monthTitle(_displayedMonth),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      onPressed: canGoNext
                          ? () {
                              setState(() {
                                _displayedMonth = DateTime(
                                  _displayedMonth.year,
                                  _displayedMonth.month + 1,
                                );
                                _selectedDate =
                                    _displayedMonth == currentMonth
                                        ? today
                                        : DateTime(
                                            _displayedMonth.year,
                                            _displayedMonth.month,
                                            1,
                                          );
                              });
                            }
                          : null,
                      icon: const Icon(Icons.chevron_right_rounded),
                      tooltip: 'Mes siguiente',
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Row(
                  children: [
                    _WeekdayLabel('L'),
                    _WeekdayLabel('M'),
                    _WeekdayLabel('X'),
                    _WeekdayLabel('J'),
                    _WeekdayLabel('V'),
                    _WeekdayLabel('S'),
                    _WeekdayLabel('D'),
                  ],
                ),
                const SizedBox(height: 6),
                _buildCalendarGrid(
                  context: context,
                  today: today,
                  daysInMonth: daysInMonth,
                  completionsByDate: completionsByDate,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Desafío del ${_selectedDate.day} de ${_monthName(_selectedDate.month)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  selectedCompletion != null
                      ? 'Completado en ${_formatDuration(selectedCompletion.elapsedSeconds)} · ${selectedCompletion.mistakesCount} errores'
                      : isSelectedActiveInProgress
                          ? 'Partida en progreso lista para reanudar.'
                          : 'Tablero determinístico del día · +40 EXP al completarlo.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () async {
                      await widget.controller.startDailyGame(_selectedDate);
                      if (context.mounted) {
                        await context.push('/game');
                      }
                    },
                    icon: Icon(
                      selectedCompletion != null
                          ? Icons.replay_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(
                      isSelectedActiveInProgress
                          ? 'Reanudar desafío'
                          : (selectedCompletion != null
                              ? 'Jugar de nuevo'
                              : 'Jugar desafío'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarGrid({
    required BuildContext context,
    required DateTime today,
    required int daysInMonth,
    required Map<String, LocalDailyCompletion> completionsByDate,
  }) {
    final firstDay = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final leadingEmpty = firstDay.weekday - 1; // Lunes = 0
    final totalSlots = leadingEmpty + daysInMonth;
    final rows = (totalSlots / 7).ceil();
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    return Column(
      children: List.generate(rows, (row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: List.generate(7, (col) {
              final slot = row * 7 + col;
              final day = slot - leadingEmpty + 1;
              if (day < 1 || day > daysInMonth) {
                return const Expanded(child: SizedBox(height: 42));
              }

              final date = DateTime(
                _displayedMonth.year,
                _displayedMonth.month,
                day,
              );
              final key = _formatDate(date);
              final isFuture = date.isAfter(today);
              final isToday = date == today;
              final isSelected = date == _selectedDate;
              final isCompleted = completionsByDate.containsKey(key);

              Color bgColor = Colors.transparent;
              Color textColor =
                  isFuture ? nona.lockedContent : scheme.onSurface;
              Border? border;

              if (isSelected) {
                bgColor = scheme.primaryContainer;
                textColor = scheme.primary;
                border = Border.all(color: scheme.primary, width: 1.5);
              } else if (isCompleted) {
                bgColor = nona.success.withValues(alpha: 0.16);
                textColor = nona.success;
              } else if (isToday) {
                border = Border.all(color: nona.notesAccent, width: 1.5);
              }

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: isFuture
                        ? null
                        : () => setState(() => _selectedDate = date),
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(10),
                        border: border,
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Text(
                            '$day',
                            style: NonaTypography.tabularData(
                              color: textColor,
                              fontSize: 13,
                              fontWeight: isSelected || isCompleted
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                          if (isCompleted)
                            Positioned(
                              right: 4,
                              bottom: 3,
                              child: Icon(
                                Icons.check_circle,
                                size: 11,
                                color: nona.success,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  static String _formatDate(DateTime d) {
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  static String _formatDuration(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  static String _monthName(int m) {
    const names = [
      'enero',
      'febrero',
      'marzo',
      'abril',
      'mayo',
      'junio',
      'julio',
      'agosto',
      'septiembre',
      'octubre',
      'noviembre',
      'diciembre',
    ];
    return names[m - 1];
  }

  static String _monthTitle(DateTime d) {
    final name = _monthName(d.month);
    return '${name[0].toUpperCase()}${name.substring(1)} ${d.year}';
  }
}

class _WeekdayLabel extends StatelessWidget {
  const _WeekdayLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}

/// Trofeo mensual en 3 estados visuales: pendiente (0), en curso (1..D-1) y ganado (D).
class _MonthlyTrophyCard extends StatelessWidget {
  const _MonthlyTrophyCard({
    required this.monthDate,
    required this.completedDays,
    required this.totalDays,
  });

  final DateTime monthDate;
  final int completedDays;
  final int totalDays;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    final isComplete = completedDays >= totalDays;
    final isInProgress = completedDays > 0 && !isComplete;

    final Color bgColor;
    final Color iconColor;
    final String statusText;

    if (isComplete) {
      bgColor = nona.notesAccentContainer;
      iconColor = nona.notesAccentText;
      statusText = '¡Trofeo mensual desbloqueado!';
    } else if (isInProgress) {
      bgColor = scheme.primaryContainer;
      iconColor = scheme.primary;
      statusText = 'En progreso · $completedDays de $totalDays días';
    } else {
      bgColor = nona.lockedSurface;
      iconColor = nona.lockedContent;
      statusText = 'Pendiente · 0 de $totalDays días';
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(14),
                border: isComplete
                    ? Border.all(color: nona.notesAccent, width: 1.5)
                    : null,
              ),
              child: Icon(
                isComplete
                    ? Icons.emoji_events_rounded
                    : Icons.emoji_events_outlined,
                size: 30,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trofeo mensual',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    statusText,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isComplete
                          ? nona.notesAccentText
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: totalDays <= 0
                          ? 0
                          : (completedDays / totalDays).clamp(0.0, 1.0),
                      minHeight: 6,
                      color: isComplete ? nona.notesAccent : scheme.primary,
                      backgroundColor: scheme.surfaceContainerHigh,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
