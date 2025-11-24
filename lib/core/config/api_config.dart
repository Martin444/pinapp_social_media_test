import 'environment_config.dart';

/// Configuración centralizada para peticiones a la API.
///
/// Proporciona endpoints, configuración de cliente HTTP y headers
/// basándose en las variables de entorno definidas.
class ApiConfig {
  ApiConfig._();

  /// URL base de la API
  static String get baseUrl => EnvironmentConfig.apiBaseUrl;

  /// Timeout para peticiones HTTP
  static Duration get timeout => Duration(seconds: EnvironmentConfig.apiTimeout);

  /// Headers por defecto para todas las peticiones
  static Map<String, String> get defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-Api-Version': EnvironmentConfig.apiVersion,
      };

  // ==================== ENDPOINTS ====================

  /// Endpoint para obtener todos los posts
  static String get postsEndpoint => '$baseUrl/posts';

  // ==================== MÉTODOS AUXILIARES ====================

  /// Obtiene headers con token de autenticación si está disponible
  ///
  /// [additionalHeaders] permite agregar headers extras a la petición
  static Map<String, String> getHeaders({
    Map<String, String>? additionalHeaders,
    String? authToken,
  }) {
    final headers = Map<String, String>.from(defaultHeaders);

    if (authToken != null && authToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }

    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }

    return headers;
  }

  /// Log de información de configuración (solo en modo debug)
  static void logConfiguration() {
    if (!EnvironmentConfig.enableNetworkLogs) return;

    print('═════════════════════════════════════');
    print('API Configuration');
    print('═════════════════════════════════════');
    print('Base URL: $baseUrl');
    print('API Version: ${EnvironmentConfig.apiVersion}');
    print('Timeout: ${timeout.inSeconds}s');
    print('Network Logs: ${EnvironmentConfig.enableNetworkLogs}');
    print('═════════════════════════════════════');
  }
}
