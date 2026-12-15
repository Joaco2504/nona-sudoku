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
  testWidgets('NonaApp arranca en Inicio con NavigationBar de 4 pestañas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final db = NonaDatabase.forTesting(NativeDatabase.memory());
    final controller = AppController(
      database: db,
      connectivityService: _OfflineConnectivity(),
      appVersionService: _StubVersionService(),
      enableSupabaseInit: false,
      clock: () => DateTime(2026, 12, 15, 10, 0),
    );
    await controller.bootstrap();
    addTearDown(() async {
      controller.dispose();
      await db.close();
    });

    await tester.pumpWidget(NonaApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Nona Sudoku'), findsOneWidget);
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Desafíos'), findsOneWidget);
    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('Ayuda'), findsOneWidget);
    expect(find.text('Nueva partida'), findsOneWidget);
  });
}
