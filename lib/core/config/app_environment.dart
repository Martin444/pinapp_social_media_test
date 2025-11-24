/// Enumeración de ambientes disponibles.
///
/// Facilita el cambio entre diferentes configuraciones de la aplicación.
enum AppEnvironment {
  /// Ambiente de desarrollo (backend local, logs activados)
  development('development', '.env.development'),

  /// Ambiente de staging (pruebas pre-producción)
  staging('staging', '.env.staging'),

  /// Ambiente de producción (logs desactivados, API productiva)
  production('production', '.env.production');

  const AppEnvironment(this.name, this.fileName);

  /// Nombre del ambiente
  final String name;

  /// Nombre del archivo .env correspondiente
  final String fileName;

  /// Obtiene el ambiente actual desde una variable de entorno del sistema
  /// o devuelve el ambiente por defecto (development)
  static AppEnvironment get current {
    const envString = String.fromEnvironment(
      'ENVIRONMENT',
      defaultValue: 'development',
    );

    return AppEnvironment.values.firstWhere(
      (env) => env.name == envString,
      orElse: () => AppEnvironment.development,
    );
  }

  /// Indica si estamos en ambiente de desarrollo
  bool get isDevelopment => this == AppEnvironment.development;

  /// Indica si estamos en ambiente de staging
  bool get isStaging => this == AppEnvironment.staging;

  /// Indica si estamos en ambiente de producción
  bool get isProduction => this == AppEnvironment.production;
}
