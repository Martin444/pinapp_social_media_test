import 'package:flutter/material.dart';
import 'features/posts/presentation/screens/post_list_screen.dart';
import 'core/config/environment_config.dart';
import 'core/config/theme_config.dart';

/// Configuración global de la aplicación.
///
/// Define el tema, rutas y configuración de MaterialApp utilizando
/// la configuración centralizada de ThemeConfig y EnvironmentConfig.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: EnvironmentConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeConfig.lightTheme,
      darkTheme: ThemeConfig.darkTheme,
      themeMode: ThemeConfig.defaultThemeMode,
      home: const PostListScreen(),
    );
  }
}
