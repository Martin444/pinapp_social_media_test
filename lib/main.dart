import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/config/environment_config.dart';
import 'core/config/api_config.dart';
import 'core/config/theme_config.dart';

/// Punto de entrada de la aplicación.
///
/// Inicializa las variables de entorno antes de lanzar la app
/// y envuelve la app en ProviderScope para habilitar Riverpod.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar variables de entorno
  await EnvironmentConfig.initialize();

  // Mostrar configuración en modo debug
  if (EnvironmentConfig.isDebugMode) {
    ApiConfig.logConfiguration();
    ThemeConfig.logConfiguration();
  }

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
