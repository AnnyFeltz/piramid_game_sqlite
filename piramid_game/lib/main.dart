import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'core/di/dependency_injection.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart' as app_theme;
import 'core/theme/theme_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // O pacote `sqflite` só tem implementação nativa para Android/iOS.
  // Em desktop (Windows/Linux/macOS) é preciso trocar a "fábrica" do banco
  // pela implementação FFI (sqflite_common_ffi), que usa o SQLite via
  // biblioteca nativa em vez de canais de plataforma mobile.
  if (!kIsWeb &&
      (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  setupDependencyInjection();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = injector.get<ThemeController>();

    return Watch((_) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'PirâmidGame IFPR-Pgua',
          theme: app_theme.lightTheme,
          darkTheme: app_theme.darkTheme,
          themeMode: themeController.themeMode.value,
          routerConfig: AppRouter.router,
        ));
  }
}