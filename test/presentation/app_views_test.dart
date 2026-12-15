import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nona_sudoku/app.dart';
import 'package:nona_sudoku/data/local/nona_database.dart';
import 'package:nona_sudoku/data/services/app_version_service.dart';
import 'package:nona_sudoku/data/services/connectivity_service.dart';
import 'package:nona_sudoku/presentation/core/app_controller.dart';

class _OfflineConnectivity implements ConnectivityService {
  @override
  Future<bool> hasConnection() async => false;

  @override
  Stream<bool> get onConnectivityChanged => const Stream<bool>.empty();
}

class _StubVersionService implements AppVersionService {
  @override
  Future<String> getVersionName() async => '1.0.0';
}

void main() {
  Future<(NonaDatabase, AppController)> createBootstrappedApp() async {
    final db = NonaDatabase.forTesting(NativeDatabase.memory());
    final controller = AppController(
      database: db,
      connectivityService: _OfflineConnectivity(),
      appVersionService: _StubVersionService(),
      enableSupabaseInit: false,
      clock: () => DateTime(2026, 12, 15, 10, 0),
    );
    await controller.bootstrap();
    return (db, controller);
  }

  group('Vistas principales de Nona Sudoku', () {
    testWidgets(
      'navega las 4 pestañas, abre Configuración con 3 categorías y persiste cambios',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final (db, controller) = await createBootstrappedApp();
        addTearDown(() async {
          controller.dispose();
          await db.close();
        });

        await tester.pumpWidget(NonaApp(controller: controller));
        await tester.pumpAndSettle();

        // Desafíos diarios
        await tester.tap(find.text('Desafíos'));
        await tester.pumpAndSettle();
        expect(find.text('Trofeo mensual'), findsOneWidget);

        // Perfil
        await tester.tap(find.text('Perfil'));
        await tester.pumpAndSettle();
        expect(find.text('Invitado local'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Estadísticas por dificultad'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Estadísticas por dificultad'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('0 / 12'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Insignias'), findsOneWidget);
        expect(find.text('0 / 12'), findsOneWidget);

        // Ayuda
        await tester.tap(find.text('Ayuda'));
        await tester.pumpAndSettle();
        expect(find.text('Reglas del Sudoku 9x9'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Pistas educativas'),
          150,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('Pistas educativas'), findsOneWidget);

        // Configuración desde AppBar
        await tester.tap(find.byTooltip('Configuración'));
        await tester.pumpAndSettle();
        expect(find.text('Visual y audio'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Asistencia en tablero'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('Asistencia en tablero'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Reglas y notas'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('Reglas y notas'), findsOneWidget);

        // Cambiar modo de entrada a Dígito primero y verificar persistencia en Drift
        await tester.scrollUntilVisible(
          find.text('Dígito primero'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.ensureVisible(find.text('Dígito primero'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Dígito primero'));
        await tester.pumpAndSettle();
        final prefs = await db.readPreferences('guest');
        expect(prefs.inputMode, equals('digit_first'));
      },
    );

    testWidgets(
      'selector de Nueva partida muestra candado en dificultades bloqueadas y al jugar oculta NavigationBar',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final (db, controller) = await createBootstrappedApp();
        addTearDown(() async {
          controller.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: NonaApp(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Nueva partida'));
        await tester.pumpAndSettle();

        expect(find.text('Fácil'), findsOneWidget);
        expect(find.text('Nivel 3'), findsOneWidget);
        expect(find.text('Nivel 6'), findsOneWidget);
        expect(find.text('Nivel 10'), findsOneWidget);
        expect(find.text('Nivel 15'), findsOneWidget);
        expect(find.text('Nivel 20'), findsOneWidget);
        expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(5));

        // Iniciar partida Fácil
        await tester.tap(find.text('Fácil'));
        await tester.pumpAndSettle();

        // NavigationBar y banner desaparecen dentro del tablero
        expect(find.byType(NavigationBar), findsNothing);
        expect(
          find.text('Espacio de banner (solo en Inicio · desaparece al jugar)'),
          findsNothing,
        );

        // Toggle Modo Notas muestra indicador inequívoco
        await tester.tap(find.text('Notas'));
        await tester.pumpAndSettle();
        expect(
          find.text('MODO NOTAS ACTIVO · Anotando candidatos 3x3'),
          findsOneWidget,
        );
        expect(find.text('Notas ON'), findsOneWidget);

        // Usar 1 pista gratuita despliega tarjeta inline y pasa a Pista +
        await tester.tap(find.text('Pista (1)'));
        await tester.pumpAndSettle();
        expect(find.text('Pista +'), findsOneWidget);
        expect(find.byTooltip('Cerrar pista'), findsOneWidget);
      },
    );
  });
}
