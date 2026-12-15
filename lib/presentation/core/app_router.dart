import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/daily/daily_screen.dart';
import '../features/game/game_screen.dart';
import '../features/help/help_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/settings/settings_screen.dart';
import 'app_controller.dart';

/// Crea la configuración declarativa de rutas de Nona Sudoku.
/// Oculta la NavigationBar inferior en `/game` y `/settings`.
GoRouter createAppRouter(AppController controller) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShellScaffold(
            navigationShell: navigationShell,
            controller: controller,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => HomeScreen(controller: controller),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/daily',
                builder: (context, state) =>
                    DailyScreen(controller: controller),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) =>
                    ProfileScreen(controller: controller),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/help',
                builder: (context, state) => const HelpScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/game',
        builder: (context, state) => GameScreen(controller: controller),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => SettingsScreen(controller: controller),
      ),
    ],
  );
}

class _AppShellScaffold extends StatelessWidget {
  const _AppShellScaffold({
    required this.navigationShell,
    required this.controller,
  });

  final StatefulNavigationShell navigationShell;
  final AppController controller;

  static const _titles = ['Nona Sudoku', 'Desafíos diarios', 'Perfil', 'Ayuda'];

  @override
  Widget build(BuildContext context) {
    final index = navigationShell.currentIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[index]),
        actions: [
          IconButton(
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Configuración',
          ),
        ],
      ),
      body: SafeArea(top: false, child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (target) {
          navigationShell.goBranch(
            target,
            initialLocation: target == index,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Desafíos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.help_outline_rounded),
            selectedIcon: Icon(Icons.help_rounded),
            label: 'Ayuda',
          ),
        ],
      ),
    );
  }
}
