# 🔧 Capa de Configuración - Variables de Entorno

## 📋 Descripción

Este proyecto implementa una **capa de configuración centralizada** que permite gestionar variables de entorno para la API, tema visual y otras configuraciones sin necesidad de recompilar la aplicación.

## 🏗️ Arquitectura

La capa de configuración se compone de tres módulos principales:

```
lib/core/config/
├── environment_config.dart  # Gestión de variables de entorno (.env)
├── api_config.dart         # Configuración de API y endpoints
└── theme_config.dart       # Configuración de temas y colores
```

### 1. **EnvironmentConfig** 📝

Gestiona el acceso a las variables definidas en el archivo `.env`.

**Variables disponibles:**
- `API_BASE_URL`: URL base de la API
- `API_TIMEOUT`: Timeout para peticiones HTTP (segundos)
- `CONNECTION_TIMEOUT`: Timeout para conexiones (segundos)
- `ENABLE_NETWORK_LOGS`: Habilitar logs de red (true/false)
- `DEBUG_MODE`: Modo debug (true/false)
- `PRIMARY_COLOR`: Color primario (hex sin #)
- `SECONDARY_COLOR`: Color secundario (hex sin #)
- `DEFAULT_THEME`: Tema por defecto (light/dark/system)
- `APP_NAME`: Nombre de la aplicación
- `API_VERSION`: Versión del API

### 2. **ApiConfig** 🌐

Centraliza la configuración de la API y proporciona endpoints tipados.

**Características:**
- URLs de endpoints centralizadas
- Headers por defecto configurables
- Timeouts configurables
- Soporte para autenticación con tokens
- Logs de configuración en modo debug

**Ejemplos de uso:**
```dart
// Obtener endpoint
final url = ApiConfig.postsEndpoint;

// Obtener headers con autenticación
final headers = ApiConfig.getHeaders(authToken: 'mi_token');

// Endpoint específico
final postUrl = ApiConfig.postEndpoint(123);
```

### 3. **ThemeConfig** 🎨

Gestiona los temas claro y oscuro de la aplicación desde variables de entorno.

**Características:**
- Colores primarios y secundarios configurables
- Temas claro y oscuro predefinidos
- Soporte para tema del sistema
- Material Design 3
- Conversión automática de colores hex

## 🚀 Configuración Inicial

### Paso 1: Crear archivo `.env`

Copia el archivo de ejemplo y ajusta los valores:

```bash
cp .env.example .env
```

### Paso 2: Configurar variables

Edita el archivo `.env` según tu entorno:

```env
# Desarrollo
API_BASE_URL=https://jsonplaceholder.typicode.com
PRIMARY_COLOR=2196F3
DEBUG_MODE=true

# Producción
API_BASE_URL=https://api.miapp.com
PRIMARY_COLOR=E91E63
DEBUG_MODE=false
```

### Paso 3: Ejecutar la aplicación

```bash
flutter pub get
flutter run
```

## 📦 Dependencias

El proyecto usa `flutter_dotenv` para gestionar variables de entorno:

```yaml
dependencies:
  flutter_dotenv: ^5.2.1
```

## 🎯 Uso en el Código

### Consumir configuración de API

```dart
import 'package:pinapp_social_media_test/core/config/api_config.dart';

// En tu repositorio
final response = await http.get(
  Uri.parse(ApiConfig.postsEndpoint),
  headers: ApiConfig.defaultHeaders,
).timeout(ApiConfig.timeout);
```

### Personalizar tema

```dart
import 'package:pinapp_social_media_test/core/config/theme_config.dart';

MaterialApp(
  theme: ThemeConfig.lightTheme,
  darkTheme: ThemeConfig.darkTheme,
  themeMode: ThemeConfig.defaultThemeMode,
  // ...
)
```

### Acceder a variables directamente

```dart
import 'package:pinapp_social_media_test/core/config/environment_config.dart';

if (EnvironmentConfig.isDebugMode) {
  print('Modo debug activado');
}

final appName = EnvironmentConfig.appName;
```

## 🔍 Debug y Logs

En modo debug, la aplicación imprime la configuración al iniciar:

```
═════════════════════════════════════
API Configuration
═════════════════════════════════════
Base URL: https://jsonplaceholder.typicode.com
API Version: v1
Timeout: 30s
Connection Timeout: 10s
Network Logs: true
═════════════════════════════════════

═════════════════════════════════════
Theme Configuration
═════════════════════════════════════
Primary Color: #2196F3
Secondary Color: #03DAC6
Default Theme: system
App Name: PinApp Social Media
═════════════════════════════════════
```

## 🌈 Ejemplos de Colores

Algunos códigos hex de colores populares (sin el #):

- **Azul Material**: `2196F3`
- **Rosa**: `E91E63`
- **Verde**: `4CAF50`
- **Naranja**: `FF9800`
- **Morado**: `9C27B0`
- **Rojo**: `F44336`
- **Teal**: `009688`

## 🔐 Seguridad

⚠️ **IMPORTANTE:**
- El archivo `.env` NO debe subirse a git (ya está en `.gitignore`)
- Usa `.env.example` para documentar las variables necesarias
- No incluyas secretos o tokens sensibles en los archivos de ejemplo
- Para producción, usa variables de entorno del sistema CI/CD

## 📚 Buenas Prácticas

1. ✅ **Siempre define valores por defecto** en `EnvironmentConfig` usando `fallback`
2. ✅ **Documenta cada variable** en `.env.example`
3. ✅ **Usa constantes tipadas** desde `ApiConfig` en lugar de strings hardcodeados
4. ✅ **Desactiva logs** en producción (`DEBUG_MODE=false`, `ENABLE_NETWORK_LOGS=false`)
5. ✅ **Mantén separados** los archivos `.env` por entorno (`.env.dev`, `.env.prod`)

## 🔄 Ambientes Múltiples

Para gestionar diferentes ambientes:

```bash
# Desarrollo
.env.development

# Staging
.env.staging

# Producción
.env.production
```

Luego carga el archivo correspondiente en `EnvironmentConfig.initialize()`.

## 🛠️ Extensibilidad

Para agregar nuevas variables:

1. **Agrega la variable en `.env`:**
   ```env
   NEW_VARIABLE=valor
   ```

2. **Expón el getter en `EnvironmentConfig`:**
   ```dart
   static String get newVariable =>
       dotenv.get('NEW_VARIABLE', fallback: 'default');
   ```

3. **Documenta en `.env.example`**

## 📖 Referencias

- [flutter_dotenv](https://pub.dev/packages/flutter_dotenv)
- [Material Design 3](https://m3.material.io/)
- [Flutter Themes](https://docs.flutter.dev/cookbook/design/themes)

---

**Desarrollado con ❤️ siguiendo principios de Clean Architecture y mejores prácticas de Flutter**
