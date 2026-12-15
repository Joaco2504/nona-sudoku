import 'package:flutter/material.dart';

import '../../../data/local/nona_database.dart';
import '../../../data/models/core_models.dart';
import '../../../domain/models/badge_definition.dart';
import '../../../domain/models/sudoku_difficulty.dart';
import '../../core/app_controller.dart';
import '../../core/theme/nona_colors.dart';
import '../../core/theme/nona_typography.dart';

/// Vista Perfil: cuenta (invitado local / correo / Google), barra de Nivel y EXP,
/// estadísticas filtrables por las 6 dificultades y grilla de las 12 insignias.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  SudokuDifficulty _selectedDifficulty = SudokuDifficulty.easy;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final account = controller.account;
    final profile = controller.profile;
    final levelProgress = controller.levelProgress;
    final badges = controller.evaluatedBadges();

    LocalPlayerStat? stat;
    for (final s in controller.stats) {
      if (s.difficulty == _selectedDifficulty.id) {
        stat = s;
        break;
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        _AccountCard(
          account: account,
          displayName: profile?.displayName,
          isBusy: controller.isBusy,
          onEditName: () => _showEditNameDialog(context),
          onEmailAuth: () => _showEmailAuthDialog(context),
          onGoogleSignIn: () => _handleGoogleSignIn(context),
          onSyncNow: () => _handleSyncNow(context),
          onSignOut: () => _handleSignOut(context),
        ),
        const SizedBox(height: 12),
        _LevelAndXpCard(
          level: levelProgress.level,
          rankTitle: levelProgress.rankTitleEs,
          xpTotal: levelProgress.xpTotal,
          xpIntoLevel: levelProgress.xpIntoLevel,
          xpRequired: levelProgress.xpRequiredForNext,
          loginStreak: profile?.loginStreak ?? 0,
        ),
        const SizedBox(height: 16),
        Text(
          'Estadísticas por dificultad',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final diff in SudokuDifficulty.values)
              ChoiceChip(
                label: Text(diff.labelEs),
                selected: _selectedDifficulty == diff,
                onSelected: (_) => setState(() => _selectedDifficulty = diff),
              ),
          ],
        ),
        const SizedBox(height: 10),
        _StatsSummaryCard(difficulty: _selectedDifficulty, stat: stat),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              'Insignias',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            Text(
              '${badges.where((b) => b.isUnlocked).length} / ${badges.length}',
              style: NonaTypography.tabularData(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: badges.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.92,
          ),
          itemBuilder: (context, index) {
            final badge = badges[index];
            return _BadgeGridTile(
              badge: badge,
              onTap: () => _showBadgeDetails(context, badge),
            );
          },
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            'Juego 100% offline · Guardado local automático',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(context).extension<NonaColors>()!.lockedContent,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showEditNameDialog(BuildContext context) async {
    final textController = TextEditingController(
      text: widget.controller.profile?.displayName ?? '',
    );
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nombre de jugador'),
        content: TextField(
          controller: textController,
          maxLength: 60,
          decoration: const InputDecoration(
            labelText: 'Nombre visible',
            hintText: 'Ej. Nona Player',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(textController.text),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    textController.dispose();
    if (saved != null && mounted) {
      await widget.controller.updateDisplayName(saved);
    }
  }

  Future<void> _showEmailAuthDialog(BuildContext context) async {
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    var isSignUp = true;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(isSignUp ? 'Crear cuenta y vincular' : 'Iniciar sesión'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Crear cuenta')),
                    ButtonSegment(value: false, label: Text('Ya tengo')),
                  ],
                  selected: {isSignUp},
                  onSelectionChanged: (s) =>
                      setDialogState(() => isSignUp = s.first),
                ),
                const SizedBox(height: 12),
                if (isSignUp) ...[
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nombre visible (opcional)',
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Contraseña'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                try {
                  if (isSignUp) {
                    await widget.controller.signUpWithEmail(
                      email: emailCtrl.text,
                      password: passCtrl.text,
                      displayName: nameCtrl.text,
                    );
                  } else {
                    await widget.controller.signInWithEmail(
                      email: emailCtrl.text,
                      password: passCtrl.text,
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No se pudo autenticar: $e')),
                    );
                  }
                }
              },
              child: Text(isSignUp ? 'Registrarme' : 'Entrar'),
            ),
          ],
        ),
      ),
    );

    emailCtrl.dispose();
    passCtrl.dispose();
    nameCtrl.dispose();
  }

  Future<void> _handleGoogleSignIn(BuildContext context) async {
    try {
      await widget.controller.signInWithGoogle();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Google Sign-In: $e')),
        );
      }
    }
  }

  Future<void> _handleSyncNow(BuildContext context) async {
    await widget.controller.syncNow();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sincronización completada.')),
      );
    }
  }

  Future<void> _handleSignOut(BuildContext context) async {
    await widget.controller.signOut();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sesión cerrada. Volviste al perfil invitado local.'),
        ),
      );
    }
  }

  void _showBadgeDetails(BuildContext context, BadgeProgress badge) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final ratio = badge.definition.target <= 0
        ? 0.0
        : (badge.progress / badge.definition.target).clamp(0.0, 1.0);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    badge.isUnlocked
                        ? Icons.military_tech_rounded
                        : Icons.lock_outline_rounded,
                    size: 28,
                    color: badge.isUnlocked
                        ? nona.notesAccentText
                        : nona.lockedContent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      badge.definition.titleEs,
                      style: Theme.of(ctx).textTheme.headlineSmall,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badge.isUnlocked
                          ? nona.notesAccentContainer
                          : scheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      badge.isUnlocked ? 'Desbloqueada' : 'Bloqueada',
                      style: Theme.of(ctx).textTheme.labelMedium?.copyWith(
                        color: badge.isUnlocked
                            ? nona.notesAccentText
                            : nona.lockedContent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Criterio de desbloqueo',
                style: Theme.of(ctx).textTheme.labelMedium?.copyWith(
                  color: scheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                badge.definition.descriptionEs,
                style: Theme.of(ctx).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: ratio,
                  minHeight: 7,
                  color: badge.isUnlocked ? nona.notesAccentText : scheme.primary,
                  backgroundColor: scheme.surfaceContainerLow,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Progreso: ${badge.progress} / ${badge.definition.target}',
                style: NonaTypography.tabularData(
                  color: badge.isUnlocked
                      ? nona.notesAccentText
                      : scheme.primary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.account,
    required this.displayName,
    required this.isBusy,
    required this.onEditName,
    required this.onEmailAuth,
    required this.onGoogleSignIn,
    required this.onSyncNow,
    required this.onSignOut,
  });

  final AuthAccountState account;
  final String? displayName;
  final bool isBusy;
  final VoidCallback onEditName;
  final VoidCallback onEmailAuth;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onSyncNow;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final title = displayName?.trim().isNotEmpty == true
        ? displayName!
        : (account.isAuthenticated ? 'Jugador Nona' : 'Invitado local');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(
                    account.isAuthenticated
                        ? Icons.verified_user_outlined
                        : Icons.person_outline_rounded,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        account.isAuthenticated
                            ? '${account.provider == AuthProviderType.google ? 'Google' : 'Correo'} · ${account.email ?? 'Sincronizado'}'
                            : '100% offline en este teléfono (sin cuenta remota)',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: isBusy ? null : onEditName,
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Editar nombre',
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (!account.isAuthenticated)
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: isBusy ? null : onEmailAuth,
                      icon: const Icon(Icons.mail_outline_rounded, size: 18),
                      label: const Text('Correo'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: isBusy ? null : onGoogleSignIn,
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 22),
                      label: const Text('Google'),
                    ),
                  ),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: isBusy ? null : onSyncNow,
                      icon: const Icon(Icons.sync_rounded, size: 18),
                      label: const Text('Sincronizar'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: isBusy ? null : onSignOut,
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: const Text('Cerrar sesión'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _LevelAndXpCard extends StatelessWidget {
  const _LevelAndXpCard({
    required this.level,
    required this.rankTitle,
    required this.xpTotal,
    required this.xpIntoLevel,
    required this.xpRequired,
    required this.loginStreak,
  });

  final int level;
  final String rankTitle;
  final int xpTotal;
  final int xpIntoLevel;
  final int xpRequired;
  final int loginStreak;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;
    final ratio = xpRequired <= 0 ? 1.0 : (xpIntoLevel / xpRequired).clamp(0.0, 1.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Nv. $level',
                  style: NonaTypography.tabularData(
                    color: scheme.primary,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rankTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '$xpTotal EXP totales',
                        style: NonaTypography.tabularData(
                          color: scheme.onSurfaceVariant,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: nona.notesAccentContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Racha $loginStreak d',
                    style: NonaTypography.tabularData(
                      color: nona.notesAccentText,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: scheme.surfaceContainerHigh,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$xpIntoLevel / $xpRequired EXP para Nivel ${level + 1}',
              style: NonaTypography.tabularData(
                color: scheme.onSurfaceVariant,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsSummaryCard extends StatelessWidget {
  const _StatsSummaryCard({required this.difficulty, required this.stat});

  final SudokuDifficulty difficulty;
  final LocalPlayerStat? stat;

  @override
  Widget build(BuildContext context) {
    final won = stat?.gamesWon ?? 0;
    final started = stat?.gamesStarted ?? 0;
    final winRate = started == 0 ? 0 : ((won / started) * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                _StatCell(label: 'Ganadas', value: '$won'),
                _StatCell(label: 'Victoria', value: '$winRate%'),
                _StatCell(
                  label: 'Mejor tiempo',
                  value: _fmtTime(stat?.bestTimeSeconds),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatCell(
                  label: 'Promedio',
                  value: _fmtTime(stat?.averageTimeSeconds),
                ),
                _StatCell(
                  label: 'Racha / Mejor',
                  value:
                      '${stat?.currentStreak ?? 0} / ${stat?.bestStreak ?? 0}',
                ),
                _StatCell(
                  label: 'Perfectas',
                  value: '${stat?.perfectGames ?? 0}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _fmtTime(int? sec) {
    if (sec == null || sec <= 0) return '--:--';
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: NonaTypography.tabularData(
              color: scheme.onSurface,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class _BadgeGridTile extends StatelessWidget {
  const _BadgeGridTile({required this.badge, required this.onTap});

  final BadgeProgress badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    final unlocked = badge.isUnlocked;
    final inProgress = !unlocked && badge.progress > 0;

    final Color bg;
    final Color fg;
    if (unlocked) {
      bg = nona.notesAccentContainer;
      fg = nona.notesAccentText;
    } else if (inProgress) {
      bg = scheme.surfaceContainerLow;
      fg = scheme.primary;
    } else {
      bg = nona.lockedSurface;
      fg = nona.lockedContent;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: unlocked
              ? Border.all(color: nona.notesAccent, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              unlocked
                  ? Icons.military_tech_rounded
                  : (inProgress
                      ? Icons.hourglass_bottom_rounded
                      : Icons.lock_outline_rounded),
              size: 24,
              color: fg,
            ),
            const SizedBox(height: 6),
            Text(
              badge.definition.titleEs,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: unlocked ? nona.notesAccentText : scheme.onSurface,
                fontSize: 11,
              ),
            ),
            if (!unlocked) ...[
              const SizedBox(height: 4),
              Text(
                '${badge.progress}/${badge.definition.target}',
                style: NonaTypography.tabularData(
                  color: fg,
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
