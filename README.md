# PinApp Social Media - Prueba Técnica

Una aplicación Flutter que consume la API de JSONPlaceholder para mostrar posts, permitir búsquedas y gestionar likes. Implementa una arquitectura escalable con gestión de configuración mediante variables de entorno.

## ✨ Características Destacadas

- 🔧 **Gestión de Configuración por Variables de Entorno**: URLs de API, colores de tema y configuraciones sin recompilar
- 🏗️ **Arquitectura Limpia**: Repository Pattern + MVVM con Riverpod
- 🎨 **Atomic Design**: Componentes reutilizables y modulares
- 🌓 **Soporte de Temas**: Claro/Oscuro/Sistema configurables
- 🔄 **Estado Reactivo**: Con Riverpod y code generation
- 📱 **Platform Channels**: Comunicación con código nativo Android

## 🏗️ Arquitectura

**Patrón aplicado: Repository Pattern + MVVM con Riverpod**

```
lib/
├── main.dart                    # Punto de entrada con ProviderScope
├── app.dart                     # Configuración de MaterialApp
├── core/                        # Utilidades y código compartido
│   ├── config/                  # ⭐ Configuración centralizada
│   │   ├── environment_config.dart  # Variables de entorno
│   │   ├── api_config.dart          # Endpoints y configuración API
│   │   ├── theme_config.dart        # Temas y colores
│   │   └── app_environment.dart     # Gestión de ambientes
│   ├── exceptions/              # Excepciones personalizadas
│   │   └── network_exception.dart
│   ├── widgets/                 # Widgets core reutilizables
│   │   └── config_info_widget.dart  # Debug widget de config
│   └── platform/                # Comunicación con código nativo
│       └── comment_channel.dart
├── features/                    # Módulos por funcionalidad
│   └── posts/
│       ├── data/                # Capa de datos
│       │   ├── models/          # Data models (DTOs)
│       │   │   └── post_model.dart (Freezed)
│       │   └── repositories/    # Implementación de repositorios
│       │       └── post_repository.dart
│       ├── providers/           # ViewModels (State Management)
│       │   └── posts_provider.dart
│       └── presentation/        # Capa de UI
│           ├── screens/         # Pantallas (Templates)
│           │   ├── post_list_screen.dart
│           │   └── post_detail_screen.dart
│           └── widgets/         # Widgets reutilizables (Atomic Design)
│               ├── post_item.dart
│               ├── post_header.dart
│               ├── post_content.dart
│               ├── comment_item.dart
│               └── comments_section.dart
└── scripts/                     # ⭐ Scripts de utilidad
    ├── switch-env.ps1           # Cambio de ambiente (Windows)
    └── switch-env.sh            # Cambio de ambiente (Unix/Mac)
```

### Principios aplicados

- ✅ **Separation of Concerns**: Capas bien definidas (Data, ViewModel, View)
- ✅ **Dependency Injection**: Riverpod providers auto-generated
- ✅ **Immutability**: Modelos con Freezed
- ✅ **Single Responsibility**: Cada clase con una única responsabilidad
- ✅ **Atomic Design**: Widgets componibles y reutilizables
- ✅ **Reactive Programming**: Estado reactivo con Riverpod
- ✅ **Configuration as Code**: Variables de entorno para flexibilidad

## 🔧 Configuración y Variables de Entorno

Este proyecto implementa una **capa de configuración centralizada** que permite gestionar:

### Variables Disponibles

| Variable | Descripción | Ejemplo |
|----------|-------------|---------|
| `API_BASE_URL` | URL base de la API | `https://jsonplaceholder.typicode.com` |
| `API_TIMEOUT` | Timeout de peticiones (segundos) | `30` |
| `ENABLE_NETWORK_LOGS` | Logs de red | `true`/`false` |
| `PRIMARY_COLOR` | Color primario (hex sin #) | `2196F3` |
| `SECONDARY_COLOR` | Color secundario (hex sin #) | `03DAC6` |
| `DEFAULT_THEME` | Tema por defecto | `light`/`dark`/`system` |
| `APP_NAME` | Nombre de la aplicación | `PinApp Social Media` |

### Configuración Rápida

1. **Copia el archivo de ejemplo:**
   ```bash
   cp .env.example .env
   ```

2. **Ajusta las variables según tu entorno** (desarrollo, producción, etc.)

3. **Ejecuta la app:**
   ```bash
   flutter pub get
   flutter run
   ```

### Cambiar entre Ambientes

**Windows (PowerShell):**
```powershell
.\scripts\switch-env.ps1 development
.\scripts\switch-env.ps1 production
```

**Unix/Mac:**
```bash
./scripts/switch-env.sh development
./scripts/switch-env.sh production
```

📖 **[Ver documentación completa de configuración](docs/configuracion_variables_entorno.md)**

## 🚀 Tecnologías y Dependencias

### Principales
- **Flutter**: Framework de UI multiplataforma
- **Riverpod** (2.6.1): State management con code generation
- **Freezed** (2.5.7): Modelos inmutables y union types
- **HTTP** (1.2.2): Cliente HTTP para consumir APIs
- **JSON Serializable** (6.8.0): Serialización automática
- **Flutter Dotenv** (5.2.1): Gestión de variables de entorno

### Dev Dependencies
- **Build Runner** (2.4.13): Code generation
- **Riverpod Generator** (2.6.2): Generación de providers
- **Flutter Lints** (5.0.0): Reglas de linting

## ⚡ Instalación y Ejecución

### Pre-requisitos
- Flutter SDK 3.6.1 o superior
- Dart SDK 3.6.1 o superior

### Pasos

1. **Clonar el repositorio**
```bash
git clone https://github.com/Martin444/pinapp_social_media_test.git
cd pinapp_social_media_test
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Generar código (Freezed, Riverpod)**
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. **Configurar variables de entorno**
```bash
# Copiar archivo de ejemplo
cp .env.example .env

# Editar según necesites o usar valores por defecto
```

5. **Ejecutar la aplicación**

**Opción A: Desde VS Code (Recomendado)**
- Presiona `F5` o click en Run > Start Debugging
- Selecciona el ambiente deseado del dropdown:
  - 🚀 Development (Default)
  - 🎯 Staging
  - 🏭 Production
  - Y más... (ver `.vscode/launch.json`)

📖 **[Ver guía completa de configuraciones de VS Code](docs/vscode_launch_setup.md)**

**Opción B: Desde Terminal**
```bash
# Modo debug (desarrollo)
flutter run --dart-define=ENVIRONMENT=development

# Staging
flutter run --dart-define=ENVIRONMENT=staging

# Producción
flutter run --dart-define=ENVIRONMENT=production

# Release (optimizado)
flutter run --release --dart-define=ENVIRONMENT=production
```

### Ejecución en plataformas específicas

```bash
# Android
flutter run -d android

# iOS (requiere macOS)
flutter run -d ios

# Chrome (web)
flutter run -d chrome
```

## ✨ Funcionalidades Implementadas

### ✅ Historia 1: Listado de posts
- Consumo de API: `https://jsonplaceholder.typicode.com/posts`
- Modelo `Post` con Freezed (inmutable, type-safe)
- Repository pattern para datos
- ListView con manejo de estados (loading/error/data)
- Widget PostItem siguiendo atomic design
- Sistema de likes integrado con postsLikesProvider

### ✅ Historia 2: Buscador de posts
- TextField expansible en AppBar
- Búsqueda en tiempo real (onChange)
- Filtrado por título y contenido (case-insensitive)
- Banner con contador de resultados
- Mensajes contextuales sin resultados
- Botón para limpiar búsqueda

### ✅ Historia 3: Navegación a detalle
- Navegación con Navigator.push pasando objeto Post
- Hero animation en título del post para transición fluida
- PostDetailScreen modular con componentes separados:
  - **PostHeader**: Título con Hero, metadata (userId, postId), chip de like
  - **PostContent**: Body del post con formato legible
  - **CommentsSection**: Sección de comentarios funcional
- Botón de like funcional en AppBar
- Sincronización de estado con postsLikesProvider
- UI coherente con Material Design 3

### ✅ Historia 4: Obtención de comentarios (nativo)
- **MethodChannel** configurado: `com.pinapp.social/comments`
- **Android (Kotlin)**: 
  - MainActivity con MethodChannel handler
  - Petición HTTP nativa usando Kotlin Coroutines
  - URL: `https://jsonplaceholder.typicode.com/comments?postId={id}`
  - Serialización JSON a Map<String, Any>
- **iOS (Swift)**:
  - AppDelegate con FlutterMethodChannel handler
  - Petición HTTP nativa usando URLSession
  - Serialización JSON en background thread
- **Flutter**:
  - Modelo `Comment` con Freezed (id, postId, name, email, body)
  - `CommentChannel` class para invocar código nativo
  - `commentsProvider` con Riverpod (FutureProvider family)
  - `CommentItem` widget (molécula) para mostrar comentario individual
  - `CommentsSection` con estados: loading, error, empty, data
  - Manejo de errores con PlatformException

### ✅ Historia 5: Like en detalle
- **Botón de like funcional** en AppBar de PostDetailScreen
- **Sincronización en tiempo real** entre listado y detalle vía `postsLikesProvider`
- **Animación de feedback**: ScaleTransition al hacer tap (escala 1.0 → 1.3 → 1.0)
- **Estados visuales claros**:
  - ❤️ Icono filled rojo cuando tiene like
  - 🤍 Icono outlined gris cuando no tiene like
- **Tooltips informativos**: "Me gusta" / "Quitar me gusta"
- **Persistencia de estado**: Los likes se mantienen al navegar entre pantallas
- **UX mejorada**: Animación suave de 300ms con curva easeInOut

### ✅ Historia 6: Sincronización de likes
- **Provider global compartido**: `postsLikesProvider` con estado `Map<int, bool>`
- **Sincronización automática bidireccional**:
  - Like en listado → se refleja en detalle inmediatamente
  - Like en detalle → se refleja en listado al volver
- **Reactivo con Riverpod**: `ref.watch()` reconstruye widgets automáticamente
- **Estados independientes**: Cada post tiene su propio estado (key = postId)
- **Fallback inteligente**: Usa `post.isLiked` inicial si no hay override en el Map
- **Sin refresh manual**: Los cambios se propagan instantáneamente
- **Funciona con búsqueda**: Los likes persisten al filtrar/limpiar búsqueda
- **Documentación de validación**: Casos de prueba en `docs/historia_6_validacion.md`

### ✅ Historia 7: Tests
- **Cobertura completa**: 34 tests pasando exitosamente
- **Tests unitarios de modelos**:
  - `post_model_test.dart`: 8 tests (toJson, fromJson, copyWith, equality, default values)
  - `comment_model_test.dart`: 7 tests (serialización, copyWith, equality)
- **Tests de providers (Riverpod)**:
  - `posts_likes_test.dart`: 9 tests
  - toggleLike con diferentes estados (false→true, true→false)
  - Manejo de múltiples posts independientes
  - Método isLiked con casos edge
  - Estado persistente a través de operaciones complejas
- **Widget tests**:
  - `post_item_test.dart`: 10 tests
  - Renderizado de UI (títulos, iconos, colores)
  - Hero animations
  - Integración con Riverpod (actualización reactiva de likes)
  - Manejo de edge cases (títulos largos)
- **Resultados**: `flutter test` → ✅ **34 tests passed**
- **Infraestructura**: ProviderContainer para testing aislado de providers


## 📁 Estructura de Providers (Riverpod)

```dart
// Provider de posts (FutureProvider)
@riverpod
Future<List<Post>> posts(PostsRef ref) async

// Provider de búsqueda (Notifier)
@riverpod
class SearchQuery extends _$SearchQuery

// Provider de posts filtrados (FutureProvider derivado)
@riverpod
Future<List<Post>> filteredPosts(FilteredPostsRef ref) async

// Provider de likes (Notifier)
@riverpod
class PostsLikes extends _$PostsLikes

// Provider de comentarios desde código nativo (FutureProvider family)
@riverpod
Future<List<Comment>> comments(CommentsRef ref, int postId) async
```

## 🎨 Diseño y UX

- **Material Design 3**: UI moderna y consistente
- **Tema personalizado**: ColorScheme con deepPurple
- **Atomic Design**: Widgets organizados en átomos, moléculas y organismos
- **Hero Animations**: Transiciones fluidas entre pantallas
- **Cards con elevación**: Mejor jerarquía visual
- **Estados de carga**: Spinners y mensajes informativos
- **Error handling**: Mensajes claros con estados de error descriptivos
- **Empty states**: Placeholders informativos cuando no hay datos
- **Responsive**: Adaptable a diferentes tamaños de pantalla
- **Platform Integration**: Comunicación nativa con Android/iOS mediante MethodChannel

## 🧪 Testing

### Ejecutar Tests

```bash
# Ejecutar todos los tests
flutter test

# Tests con cobertura
flutter test --coverage

# Ver reporte de cobertura (requiere lcov)
genhtml coverage/lcov.info -o coverage/html
```

### Suite de Tests (34 tests ✅)

#### Tests Unitarios - Modelos
- **Post Model** (8 tests):
  - Creación de instancias
  - Serialización JSON (toJson/fromJson)
  - Método copyWith
  - Equality y hashCode
  - Valor default de isLiked
  
- **Comment Model** (7 tests):
  - Instanciación con todos los campos
  - JSON serialization/deserialization
  - copyWith functionality
  - Equality operations

#### Tests de Providers
- **PostsLikes Provider** (9 tests):
  - Inicialización con estado vacío
  - Toggle like (false → true, true → false)
  - Manejo independiente de múltiples posts
  - Método isLiked con casos edge
  - Persistencia de estado en operaciones complejas

#### Widget Tests
- **PostItem Widget** (10 tests):
  - Renderizado de título y metadata
  - Estados de like/unlike (iconos, colores, textos)
  - Hero animation tag verification
  - Actualización reactiva desde provider
  - Edge cases (títulos largos, ellipsis)
  - Estructura de widgets (Card, ListTile, Icons)


## 📝 Decisiones Técnicas

### ¿Por qué Riverpod en lugar de Provider/Bloc?
- **Type-safety**: Compile-time safety con code generation
- **Performance**: Rebuild optimization automático
- **Developer Experience**: Menos boilerplate, mejor debugging
- **Testability**: Fácil de mockear y testear

### ¿Por qué Freezed?
- **Immutability**: Previene bugs de mutación
- **Code generation**: copyWith, equality, toString gratis
- **Union types**: Perfecto para estados y eventos
- **JSON serialization**: Integración perfecta con json_serializable

### ¿Por qué no Domain layer completa?
Para esta prueba técnica, Repository Pattern es suficiente. 
En un proyecto empresarial grande, se agregarían:
- `domain/entities/` - Entidades de negocio
- `domain/repositories/` - Interfaces
- `domain/usecases/` - Casos de uso
- `data/datasources/` - Remote y Local

### ¿Por qué MethodChannel para comentarios?
- **Requisito de prueba técnica**: Historia 4 requiere código nativo
- **Platform-specific APIs**: Demuestra integración con código nativo Android/iOS
- **HTTP nativo**: Uso de librerías nativas (URLSession en iOS, URL en Android)
- **Background threads**: Manejo correcto de threads (Coroutines/DispatchQueue)
- **Production-ready**: Manejo de errores y serialización robusta

## 🔧 Comandos Útiles

```bash
# Limpiar cache
flutter clean

# Actualizar dependencias
flutter pub upgrade

# Analizar código
flutter analyze

# Formatear código
dart format .

# Regenerar código generado
dart run build_runner watch --delete-conflicting-outputs

# Ejecutar en Android
flutter run -d android

# Ejecutar en iOS (requiere macOS)
flutter run -d ios
```

## 📦 API Utilizada

**JSONPlaceholder** - API REST de prueba
- Posts: `https://jsonplaceholder.typicode.com/posts`
- Comments: `https://jsonplaceholder.typicode.com/comments?postId={id}` (consumida desde código nativo)

## 🏆 Características Destacadas

### 🎯 Code Generation
- Freezed para modelos inmutables
- Riverpod code generation para providers type-safe
- JSON serialization automática
- 65+ archivos generados automáticamente

### 🔄 State Management
- Riverpod con annotations
- Providers reactivos con invalidación automática
- Estado global de likes sincronizado
- FutureProvider family para comentarios por postId

### 📱 Platform Integration
- MethodChannel bidireccional Flutter ↔ Native
- HTTP requests nativos en Kotlin (Android) y Swift (iOS)
- Background thread handling (Coroutines/DispatchQueue)
- Error handling robusto con PlatformException

### 🎨 UI/UX
- Atomic Design: componentes modulares y reutilizables
- Hero animations para transiciones fluidas
- Material Design 3 con tema personalizado
- Estados reactivos: loading, error, empty, data
- Responsive design adaptable

### 📐 Architecture
- Repository Pattern + MVVM
- Separation of concerns: Data, ViewModel, View
- Dependency Injection con Riverpod
- Single Responsibility Principle
- Testability-first approach

## 👨‍💻 Autor

**Martin444**
- GitHub: [@Martin444](https://github.com/Martin444)
- Notion: [PinApp Prueba Tecnica](https://www.notion.so/2b506837294f81aa878cd0e360e3d298?v=2b506837294f813da9b3000c4b878780&source=copy_link)

## 📄 Licencia

Este proyecto es una prueba técnica para PinApp.
