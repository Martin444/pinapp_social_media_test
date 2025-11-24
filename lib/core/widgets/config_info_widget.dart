import 'package:flutter/material.dart';
import '../config/environment_config.dart';
import '../config/api_config.dart';
import '../config/theme_config.dart';

/// Widget para mostrar información de configuración actual.
///
/// Útil para debugging y verificar que las variables de entorno
/// se están cargando correctamente. Solo debe usarse en modo debug.
class ConfigInfoWidget extends StatelessWidget {
  const ConfigInfoWidget({super.key});

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey[700],
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorRow(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
            style: TextStyle(
              color: Colors.grey[700],
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!EnvironmentConfig.isDebugMode) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.all(16),
      child: ExpansionTile(
        leading: const Icon(Icons.settings),
        title: const Text('Configuración Actual'),
        subtitle: Text('Ambiente: ${EnvironmentConfig.currentEnvironment.name}'),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSection('🌐 API', [
                  _buildInfoRow('Base URL', ApiConfig.baseUrl),
                  _buildInfoRow('Versión', EnvironmentConfig.apiVersion),
                  _buildInfoRow('Timeout', '${ApiConfig.timeout.inSeconds}s'),
                  _buildInfoRow('Logs de Red', EnvironmentConfig.enableNetworkLogs ? '✅' : '❌'),
                ]),
                const Divider(),
                _buildSection('🎨 Tema', [
                  _buildInfoRow('App Name', EnvironmentConfig.appName),
                  _buildInfoRow('Tema', EnvironmentConfig.defaultTheme),
                  _buildColorRow('Color Primario', ThemeConfig.primaryColor),
                ]),
                const Divider(),
                _buildSection('🔧 Sistema', [
                  _buildInfoRow('Ambiente', EnvironmentConfig.currentEnvironment.name),
                  _buildInfoRow('Debug Mode', EnvironmentConfig.isDebugMode ? '✅' : '❌'),
                  _buildInfoRow('Es Desarrollo', EnvironmentConfig.currentEnvironment.isDevelopment ? '✅' : '❌'),
                  _buildInfoRow('Es Producción', EnvironmentConfig.currentEnvironment.isProduction ? '✅' : '❌'),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
