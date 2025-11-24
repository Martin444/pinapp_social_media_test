import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app_environment.dart';

/// Configuración centralizada de variables de entorno.
///
/// Gestiona el acceso a todas las variables definidas en archivos .env
/// proporcionando valores por defecto seguros cuando no están definidas.
class EnvironmentConfig {
  EnvironmentConfig._();

  /// Ambiente actual de la aplicación
  static AppEnvironment currentEnvironment = AppEnvironment.current;

  /// Inicializa la configuración cargando el archivo .env
  ///
  /// Debe ser llamado antes de [runApp] en el main.dart
  ///
  /// [environment] permite especificar el ambiente manualmente.
  /// Si no se especifica, se usa el ambiente por defecto (.env)
  static Future<void> initialize({AppEnvironment? environment}) async {
    if (environment != null) {
      currentEnvironment = environment;
    }

    // En desarrollo, intenta cargar el archivo específico del ambiente
    // Si no existe, usa .env por defecto
    try {
      await dotenv.load(fileName: currentEnvironment.fileName);
    } catch (e) {
      // Si falla, intenta con .env por defecto
      await dotenv.load(fileName: '.env');
    }
  }

  /// URL base de la API
  static String get apiBaseUrl => dotenv.get('API_BASE_URL', fallback: 'https://jsonplaceholder.typicode.com');

  /// Timeout para peticiones HTTP en segundos
  static int get apiTimeout => int.tryParse(dotenv.get('API_TIMEOUT', fallback: '30')) ?? 30;

  /// Habilitar logs de red (útil en desarrollo)
  static bool get enableNetworkLogs => dotenv.get('ENABLE_NETWORK_LOGS', fallback: 'false').toLowerCase() == 'true';

  /// Habilitar modo debug
  static bool get isDebugMode => dotenv.get('DEBUG_MODE', fallback: 'false').toLowerCase() == 'true';

  /// Color primario de la aplicación (formato hex sin #)
  static String get primaryColorHex => dotenv.get('PRIMARY_COLOR', fallback: '2196F3');

  /// Tema por defecto: 'light', 'dark' o 'system'
  static String get defaultTheme => dotenv.get('DEFAULT_THEME', fallback: 'system');

  /// Nombre de la aplicación (útil para personalización)
  static String get appName => dotenv.get('APP_NAME', fallback: 'PinApp Social Media');

  /// Versión del API
  static String get apiVersion => dotenv.get('API_VERSION', fallback: 'v1');
}
