import 'package:flutter/material.dart';

import '../../core/theme/nona_colors.dart';

/// Vista Ayuda (?): guía ordenada en tarjetas sobre reglas, notas 3x3,
/// pistas educativas, combos/progresión y funcionamiento offline.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final nona = Theme.of(context).extension<NonaColors>()!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
      children: [
        _HelpCard(
          icon: Icons.grid_on_rounded,
          accent: scheme.primary,
          title: 'Reglas del Sudoku 9x9',
          body:
              'Completá la grilla con dígitos del 1 al 9 sin repetir ningún número en la misma fila, columna o bloque de 3x3. Cada tablero generado en Nona tiene una única solución lógica comprobada.',
        ),
        const SizedBox(height: 12),
        _HelpCard(
          icon: Icons.edit_note_rounded,
          accent: nona.notesAccent,
          title: 'Notas 3x3 y borrado automático',
          body:
              'Activá el Modo Notas (resaltado en ocre-ámbar) para anotar candidatos en su posición fija dentro de cada celda. Al colocar un número válido, Nona borra automáticamente ese candidato en su fila, columna y bloque.',
        ),
        const SizedBox(height: 12),
        _HelpCard(
          icon: Icons.lightbulb_outline_rounded,
          accent: nona.notesAccent,
          title: 'Pistas educativas',
          body:
              'Cada partida incluye 1 pista gratuita que explica el razonamiento lógico del paso (por ejemplo, candidato único oculto o en celda) y resalta las celdas de apoyo. Si necesitás más, podés desbloquear pistas extra mediante anuncio bonificado.',
        ),
        const SizedBox(height: 12),
        _HelpCard(
          icon: Icons.auto_awesome_outlined,
          accent: nona.success,
          title: 'Combos, EXP y dificultades',
          body:
              'Cerrar una fila, columna, bloque o los 9 dígitos de un número dispara un pulso visual. Ganar partidas, mantener racha de conexión y resolver desafíos diarios suma EXP para subir de nivel y desbloquear Medio (Nv.3), Difícil (Nv.6), Experto (Nv.10), Maestro (Nv.15) y Extremo (Nv.20). También podés desbloquear hasta Experto ganando 1 partida sin errores en Medio.',
        ),
        const SizedBox(height: 12),
        _HelpCard(
          icon: Icons.cloud_off_rounded,
          accent: scheme.primary,
          title: '100% offline y respaldo opcional',
          body:
              'Podés jugar sin conexión y sin crear cuenta en modo invitado local. Si elegís vincular Google o correo desde Perfil, tu progreso se fusiona de forma segura manteniendo tus mejores tiempos, rachas e insignias.',
        ),
      ],
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    body,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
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
