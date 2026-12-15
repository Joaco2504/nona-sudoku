import 'package:flutter/material.dart';

import '../../../data/models/core_models.dart';

/// Bloqueo operativo limpio cuando `core.record_activity` reporta mantenimiento,
/// versión mínima requerida o cuenta suspendida/baneada.
class AppGateBlockingScreen extends StatelessWidget {
  const AppGateBlockingScreen({
    super.key,
    required this.decision,
    required this.onRetry,
  });

  final CoreActivityDecision decision;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (icon, title, body) = switch (decision.gateStatus) {
      AppGateStatus.maintenance => (
          Icons.build_circle_outlined,
          'En mantenimiento',
          decision.maintenanceMessage?.trim().isNotEmpty == true
              ? decision.maintenanceMessage!
              : 'Estamos realizando mejoras. Intentá nuevamente en unos minutos.',
        ),
      AppGateStatus.disabled => (
          Icons.block_outlined,
          'Aplicación deshabilitada',
          'Esta versión de Nona Sudoku ya no se encuentra disponible.',
        ),
      AppGateStatus.updateRequired => (
          Icons.system_update_outlined,
          'Actualización requerida',
          'Necesitás actualizar a la versión ${decision.minVersion ?? 'más reciente'} en Google Play para continuar.',
        ),
      AppGateStatus.banned || AppGateStatus.suspended => (
          Icons.gpp_bad_outlined,
          'Acceso restringido',
          'Tu cuenta fue suspendida temporalmente para los servicios en línea.',
        ),
      _ => (
          Icons.info_outline,
          'Verificación pendiente',
          'Tu cuenta requiere verificación para continuar.',
        ),
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 48, color: scheme.error),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      body,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
