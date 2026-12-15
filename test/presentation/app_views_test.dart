import 'package:drift/drift.dart';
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

        // Inicio despejado: sin aviso de offline ni tarjeta separada de nivel
        expect(find.text('Desafío diario'), findsOneWidget);
        expect(find.text('Nueva partida'), findsOneWidget);
        expect(
          find.text('Juego 100% offline · Sincronización silenciosa'),
          findsNothing,
        );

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

        // Tocar insignia muestra criterio de desbloqueo
        await tester.scrollUntilVisible(
          find.text('Primer Paso'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Primer Paso'));
        await tester.pumpAndSettle();
        expect(find.text('Criterio de desbloqueo'), findsOneWidget);
        Navigator.of(tester.element(find.text('Criterio de desbloqueo'))).pop();
        await tester.pumpAndSettle();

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
      'selector de Nueva partida, tablero pulido, píldora interactiva y pausa completa',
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

        // Cabecera con progreso de nivel + EXP base visible en todas las tarjetas (incluso bloqueadas)
        expect(find.text('Nv. 1'), findsOneWidget);
        expect(find.text('+25 EXP'), findsOneWidget);
        expect(find.text('+50 EXP'), findsOneWidget);
        expect(find.text('+90 EXP'), findsOneWidget);
        expect(find.text('+140 EXP'), findsOneWidget);
        expect(find.text('+200 EXP'), findsOneWidget);
        expect(find.text('+280 EXP'), findsOneWidget);
        expect(find.text('Nivel 3'), findsOneWidget);
        expect(find.text('Nivel 6'), findsOneWidget);
        expect(find.text('Nivel 10'), findsOneWidget);
        expect(find.text('Nivel 15'), findsOneWidget);
        expect(find.text('Nivel 20'), findsOneWidget);
        expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(5));

        // Iniciar partida Fácil
        await tester.tap(find.text('Fácil'));
        await tester.pumpAndSettle();

        // NavigationBar, banner y Configuración superior desaparecen dentro del tablero
        expect(find.byType(NavigationBar), findsNothing);
        expect(
          find.text('Espacio de banner (solo en Inicio · desaparece al jugar)'),
          findsNothing,
        );
        expect(find.byTooltip('Configuración'), findsNothing);

        // Píldora de entrada interactiva se sincroniza con Configuración/Drift
        expect(find.text('Entrada: Celda primero'), findsOneWidget);
        await tester.tap(find.text('Entrada: Celda primero'));
        await tester.pumpAndSettle();
        expect(find.text('Entrada: Dígito primero'), findsOneWidget);
        final updatedPrefs = await db.readPreferences('guest');
        expect(updatedPrefs.inputMode, equals('digit_first'));

        // Botón Notas con badge explícito OFF -> ON
        expect(find.text('OFF'), findsOneWidget);
        await tester.tap(find.text('Notas'));
        await tester.pumpAndSettle();
        expect(
          find.text('MODO NOTAS ACTIVO · Anotando candidatos 3x3'),
          findsOneWidget,
        );
        expect(find.text('ON'), findsOneWidget);

        // Pista muestra badge '1' y luego pasa a ícono de video
        expect(find.text('1'), findsWidgets);
        await tester.tap(find.text('Pista'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Cerrar pista'), findsOneWidget);
        expect(find.byIcon(Icons.ondemand_video_rounded), findsOneWidget);

        // Pausa muestra Configuración, Reiniciar partida y bloquea botón Atrás
        await tester.tap(find.byTooltip('Pausar'));
        await tester.pumpAndSettle();
        expect(find.text('Partida en pausa'), findsOneWidget);
        expect(find.text('Configuración'), findsOneWidget);
        expect(find.text('Reiniciar partida'), findsOneWidget);

        // Botón Atrás del sistema no abandona la partida mientras está pausada
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.text('Partida en pausa'), findsOneWidget);

        // Reiniciar partida pide confirmación y vuelve al tablero en curso
        await tester.tap(find.text('Reiniciar partida'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Se perderá el progreso actual de este tablero y el cronómetro volverá a cero. ¿Querés reiniciar?',
          ),
          findsOneWidget,
        );
        await tester.tap(find.text('Reiniciar'));
        await tester.pumpAndSettle();
        expect(find.text('Partida en pausa'), findsNothing);
      },
    );

    testWidgets(
      'ganar Medio sin errores desbloquea hasta Experto manteniendo Maestro y Extremo bloqueados',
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

        final grid81 = '123456789' * 9;
        await db.upsertSavedGame(
          LocalSavedGamesCompanion.insert(
            id: 'won_medium_clean',
            accountScope: 'guest',
            mode: 'classic',
            difficulty: 'medium',
            puzzleGrid: grid81,
            solutionGrid: grid81,
            currentGrid: grid81,
            mistakesCount: const Value(0),
            status: const Value('won'),
            clientUpdatedAt: Value(DateTime(2026, 12, 15, 11, 0)),
            updatedAt: Value(DateTime(2026, 12, 15, 11, 0)),
          ),
        );
        await controller.refreshAll();

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: NonaApp(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Nueva partida'));
        await tester.pumpAndSettle();

        expect(controller.hasZeroMistakeMediumWin, isTrue);
        expect(find.text('Desbloqueado por Medio sin errores'), findsNWidgets(2));
        expect(find.text('Nivel 3'), findsOneWidget);
        expect(find.text('Nivel 6'), findsNothing);
        expect(find.text('Nivel 10'), findsNothing);
        expect(find.text('Nivel 15'), findsOneWidget);
        expect(find.text('Nivel 20'), findsOneWidget);
        expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(3));
      },
    );
  });
}
