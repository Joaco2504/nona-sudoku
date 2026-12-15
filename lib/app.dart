import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'presentation/core/app_controller.dart';
import 'presentation/core/app_router.dart';
import 'presentation/core/theme/nona_theme.dart';
import 'presentation/core/widgets/app_gate_overlay.dart';

/// Raíz de Nona Sudoku conectada al AppController, GoRouter y temas Caliza / Pizarra Nocturna.
class NonaApp extends StatefulWidget {
  const NonaApp({
    super.key,
    required this.controller,
  });

  final AppController controller;

  @override
  State<NonaApp> createState() => _NonaAppState();
}

class _NonaAppState extends State<NonaApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(widget.controller);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final gate = widget.controller.gateDecision;

        if (!widget.controller.isInitialized) {
          return MaterialApp(
            title: 'Nona',
            debugShowCheckedModeBanner: false,
            theme: NonaTheme.light(),
            darkTheme: NonaTheme.dark(),
            themeMode: widget.controller.themeMode,
            home: const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        if (gate != null && gate.isBlocked) {
          return MaterialApp(
            title: 'Nona',
            debugShowCheckedModeBanner: false,
            theme: NonaTheme.light(),
            darkTheme: NonaTheme.dark(),
            themeMode: widget.controller.themeMode,
            home: AppGateBlockingScreen(
              decision: gate,
              onRetry: widget.controller.syncNow,
            ),
          );
        }

        return MaterialApp.router(
          title: 'Nona',
          debugShowCheckedModeBanner: false,
          theme: NonaTheme.light(),
          darkTheme: NonaTheme.dark(),
          themeMode: widget.controller.themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}
