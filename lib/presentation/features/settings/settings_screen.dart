import 'package:flutter/material.dart';

import '../../core/app_controller.dart';
import '../../core/theme/nona_colors.dart';
import '../../core/widgets/subscription_sheet.dart';

/// Configuración agrupada exactamente en 3 categorías:
/// Visual y audio, Asistencia en tablero, Reglas y notas + Suscripción y privacidad.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final prefs = controller.preferences;
          final scheme = Theme.of(context).colorScheme;
          final nona = Theme.of(context).extension<NonaColors>()!;

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                const _SectionHeader(title: 'Visual y audio'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tema de la pizarra',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(
                                    value: 'system',
                                    label: Text('Sistema'),
                                  ),
                                  ButtonSegment(
                                    value: 'light',
                                    label: Text('Caliza'),
                                  ),
                                  ButtonSegment(
                                    value: 'dark',
                                    label: Text('Pizarra'),
                                  ),
                                ],
                                selected: {prefs.themePreference},
                                onSelectionChanged: (sel) {
                                  controller.savePreferences(
                                    prefs.copyWith(themePreference: sel.first),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Sonidos sutiles'),
                        subtitle: const Text(
                          'Confirmación auditiva en toques y victoria',
                        ),
                        value: prefs.soundEnabled,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(soundEnabled: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Vibración háptica'),
                        subtitle: const Text(
                          'Pulso táctil en acciones y errores',
                        ),
                        value: prefs.hapticsEnabled,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(hapticsEnabled: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Resaltar dígitos iguales'),
                        value: prefs.highlightSameDigits,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(highlightSameDigits: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Resaltar fila, columna y bloque'),
                        value: prefs.highlightPeers,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(highlightPeers: v),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const _SectionHeader(title: 'Asistencia en tablero'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Comprobación automática de errores'),
                        subtitle: const Text(
                          'Valida cada dígito contra la solución única',
                        ),
                        value: prefs.autoCheckErrors,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(autoCheckErrors: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Destacar duplicados'),
                        subtitle: const Text(
                          'Señala conflictos en fila, columna o bloque 3x3',
                        ),
                        value: prefs.highlightDuplicates,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(highlightDuplicates: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Contador restante en teclado 1-9'),
                        value: prefs.showRemainingCounter,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(showRemainingCounter: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Mostrar cronómetro'),
                        value: prefs.showTimer,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(showTimer: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Onda visual en combos'),
                        subtitle: const Text(
                          'Pulso al completar fila, columna, bloque o los 9 dígitos',
                        ),
                        value: prefs.highlightCombos,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(highlightCombos: v),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const _SectionHeader(title: 'Reglas y notas'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Límite de 3 errores'),
                        subtitle: const Text(
                          'Finaliza la partida al acumular 3 fallos',
                        ),
                        value: prefs.mistakeLimitEnabled,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(mistakeLimitEnabled: v),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Borrado automático de notas'),
                        subtitle: const Text(
                          'Limpia candidatos en fila, columna y bloque al acertar',
                        ),
                        value: prefs.autoClearNotes,
                        onChanged: (v) => controller.savePreferences(
                          prefs.copyWith(autoClearNotes: v),
                        ),
                      ),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Modo de entrada',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(
                                    value: 'cell_first',
                                    label: Text('Celda primero'),
                                  ),
                                  ButtonSegment(
                                    value: 'digit_first',
                                    label: Text('Dígito primero'),
                                  ),
                                ],
                                selected: {prefs.inputMode},
                                onSelectionChanged: (sel) {
                                  controller.savePreferences(
                                    prefs.copyWith(inputMode: sel.first),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const _SectionHeader(title: 'Suscripción y privacidad'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.workspace_premium_outlined,
                          color: nona.notesAccent,
                        ),
                        title: Text(
                          controller.isAdFree
                              ? 'Suscripción sin anuncios activa'
                              : 'Quitar anuncios',
                        ),
                        subtitle: const Text('5 USD/mes o 50 USD/año'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => showSubscriptionSheet(
                          context,
                          isAdFree: controller.isAdFree,
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(
                          Icons.shield_outlined,
                          color: scheme.primary,
                        ),
                        title: const Text('Datos locales y privacidad'),
                        subtitle: Text(
                          controller.account.isAuthenticated
                              ? 'Juego 100% offline con progreso separado por usuario y respaldado en Supabase (v${controller.appVersion}).'
                              : 'Juego 100% offline en modo invitado local en el teléfono sin crear usuario remoto (v${controller.appVersion}).',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
