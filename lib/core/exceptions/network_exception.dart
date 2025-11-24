/// Excepción base para errores en la capa de red.
class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  const NetworkException(this.message, [this.statusCode]);

  @override
  String toString() => 'NetworkException: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}

/// Excepción para errores de parseo de datos.
class ParseException implements Exception {
  final String message;

  const ParseException(this.message);

  @override
  String toString() => 'ParseException: $message';
}
