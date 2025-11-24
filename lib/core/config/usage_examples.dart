/// Ejemplos de uso de la capa de configuración
///
/// Este archivo muestra diferentes casos de uso de la capa de configuración
/// implementada con variables de entorno.
// ignore_for_file: avoid_print, unused_import

import 'package:flutter/material.dart';
import 'package:pinapp_social_media_test/core/config/api_config.dart';
import 'package:pinapp_social_media_test/core/config/environment_config.dart';
import 'package:pinapp_social_media_test/core/config/theme_config.dart';
import 'package:http/http.dart' as http;

// ========================================
// EJEMPLO 1: Usar configuración de API
// ========================================

class ExampleApiUsage {
  /// Ejemplo de cómo hacer una petición HTTP usando ApiConfig
  Future<void> fetchData() async {
    try {
      // Usar el endpoint centralizado
      final response = await http
          .get(
            Uri.parse(ApiConfig.postsEndpoint),
            headers: ApiConfig.defaultHeaders,
          )
          .timeout(ApiConfig.timeout);

      if (response.statusCode == 200) {
        print('✅ Data obtenida correctamente');
      }
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  /// Ejemplo de petición con autenticación
  Future<void> fetchAuthenticatedData(String token) async {
    final headers = ApiConfig.getHeaders(
      authToken: token,
      additionalHeaders: {'X-Custom-Header': 'valor'},
    );

    final response = await http.get(
      Uri.parse(ApiConfig.postsEndpoint),
      headers: headers,
    );

    print('Status: ${response.statusCode}');
  }

  /// Ejemplo de construcción de URL personalizada
  String buildCustomUrl(String endpoint) {
    return '${ApiConfig.baseUrl}/$endpoint';
    // Ejemplo: "https://api.com/custom/endpoint"
  }
}

// ========================================
// EJEMPLO 2: Acceder a variables de entorno
// ========================================

class ExampleEnvironmentUsage {
  void showConfiguration() {
    // Acceder a variables individuales
    print('API Base URL: ${EnvironmentConfig.apiBaseUrl}');
    print('App Name: ${EnvironmentConfig.appName}');
    print('Debug Mode: ${EnvironmentConfig.isDebugMode}');

    // Verificar ambiente actual
    if (EnvironmentConfig.currentEnvironment.isDevelopment) {
      print('🔧 Modo desarrollo activado');
    }

    // Usar timeout en segundos
    final timeoutSeconds = EnvironmentConfig.apiTimeout;
    print('Timeout configurado: ${timeoutSeconds}s');
  }

  /// Ejemplo de logging condicional
  void conditionalLogging(String message) {
    if (EnvironmentConfig.enableNetworkLogs) {
      print('[NETWORK] $message');
    }
  }
}

// ========================================
// EJEMPLO 3: Usar configuración de tema
// ========================================

class ExampleThemeUsage extends StatelessWidget {
  const ExampleThemeUsage({super.key});

  @override
  Widget build(BuildContext context) {
    // Usar el tema configurado en MaterialApp
    return MaterialApp(
      title: EnvironmentConfig.appName,
      theme: ThemeConfig.lightTheme,
      darkTheme: ThemeConfig.darkTheme,
      themeMode: ThemeConfig.defaultThemeMode,
      home: const ExampleHome(),
    );
  }
}

class ExampleHome extends StatelessWidget {
  const ExampleHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(EnvironmentConfig.appName),
        // El color se toma automáticamente del tema
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Usar color primario directamente
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: ThemeConfig.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 50,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Tema configurado desde variables de entorno',
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ========================================
// EJEMPLO 4: Inicialización con ambiente específico
// ========================================

/// En main.dart puedes inicializar con un ambiente específico:
///
/// ```dart
/// Future<void> main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///
///   // Opción 1: Cargar ambiente específico
///   await EnvironmentConfig.initialize(
///     environment: AppEnvironment.development,
///   );
///
///   // Opción 2: Dejar que se cargue el por defecto (.env)
///   await EnvironmentConfig.initialize();
///
///   runApp(const ProviderScope(child: App()));
/// }
/// ```

// ========================================
// EJEMPLO 5: Widget personalizado con configuración
// ========================================

class CustomConfigurableWidget extends StatelessWidget {
  const CustomConfigurableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Cambiar comportamiento según ambiente
    final isDevelopment = EnvironmentConfig.currentEnvironment.isDevelopment;

    return Card(
      color: isDevelopment ? Colors.yellow.shade100 : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (isDevelopment)
              const Text(
                '🔧 Modo Desarrollo',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            Text('API: ${ApiConfig.baseUrl}'),
            Text('Timeout: ${ApiConfig.timeout.inSeconds}s'),
          ],
        ),
      ),
    );
  }
}

// ========================================
// EJEMPLO 6: Uso en tests
// ========================================

/// En tus tests puedes mockear las variables de entorno:
///
/// ```dart
/// testWidgets('Widget shows correct app name', (tester) async {
///   // Inicializar con ambiente de test
///   await EnvironmentConfig.initialize(
///     environment: AppEnvironment.development,
///   );
///
///   await tester.pumpWidget(const ExampleThemeUsage());
///
///   expect(
///     find.text(EnvironmentConfig.appName),
///     findsOneWidget,
///   );
/// });
/// ```
