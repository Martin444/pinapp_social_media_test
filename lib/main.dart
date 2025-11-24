import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

/// Punto de entrada de la aplicación.
///
/// Envuelve la app en ProviderScope para habilitar Riverpod.
void main() {
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
