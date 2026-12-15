import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'presentation/core/app_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  final controller = AppController();
  await controller.bootstrap();

  runApp(NonaApp(controller: controller));
}
