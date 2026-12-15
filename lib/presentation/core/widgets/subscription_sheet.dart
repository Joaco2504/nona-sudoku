import 'package:flutter/material.dart';

import '../theme/nona_colors.dart';
import '../theme/nona_typography.dart';

/// Hoja modal discreta para presentar los planes sin anuncios (Google Play Billing).
Future<void> showSubscriptionSheet(
  BuildContext context, {
  required bool isAdFree,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) {
      final scheme = Theme.of(ctx).colorScheme;
      final nona = Theme.of(ctx).extension<NonaColors>()!;

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.workspace_premium_outlined,
                    color: nona.notesAccent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isAdFree ? 'Suscripción activa' : 'Nona sin anuncios',
                      style: Theme.of(ctx).textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isAdFree
                    ? 'Tu cuenta ya cuenta con el beneficio sin publicidad en Inicio, nuevas partidas y pistas.'
                    : 'Jugá sin banner en Inicio, sin intersticiales al empezar partidas y sin pausas.',
                style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              _PlanTile(
                title: 'Plan Mensual',
                price: '5 USD / mes',
                subtitle: 'Renovación mensual vía Google Play',
                highlighted: false,
                onTap: () => _showBillingPending(ctx),
              ),
              const SizedBox(height: 10),
              _PlanTile(
                title: 'Plan Anual',
                price: '50 USD / año',
                subtitle: 'Ahorrá 2 meses al año vía Google Play',
                highlighted: true,
                onTap: () => _showBillingPending(ctx),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void _showBillingPending(BuildContext context) {
  Navigator.of(context).pop();
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Integración de Google Play Billing disponible en la build de tienda.',
      ),
    ),
  );
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.title,
    required this.price,
    required this.subtitle,
    required this.highlighted,
    required this.onTap,
  });

  final String title;
  final String price;
  final String subtitle;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: highlighted
              ? scheme.primaryContainer
              : scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: highlighted ? scheme.primary : scheme.outlineVariant,
            width: highlighted ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleMedium),
                      if (highlighted) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: nona.notesAccentContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Recomendado',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: nona.notesAccent),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              price,
              style: NonaTypography.tabularData(
                color: highlighted ? scheme.primary : scheme.onSurface,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
