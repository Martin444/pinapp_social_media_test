# PinApp Social Media - Prueba Técnica

Una aplicación Flutter que consume la API de JSONPlaceholder para mostrar posts, permitir búsquedas y gestionar likes.

## 🏗️ Arquitectura

**Patrón aplicado: Repository Pattern + MVVM con Riverpod**

```
lib/
├── main.dart                    # Punto de entrada con ProviderScope
├── app.dart                     # Configuración de MaterialApp
├── core/                        # Utilidades y código compartido
│   └── exceptions/              # Excepciones personalizadas
│       └── network_exception.dart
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
│           ├── screens/         # Pantallas
│           │   └── post_list_screen.dart
│           └── widgets/         # Widgets reutilizables (Atomic Design)
│               └── post_item.dart
```

### Principios aplicados

- ✅ **Separation of Concerns**: Capas bien definidas (Data, ViewModel, View)
- ✅ **Dependency Injection**: Riverpod providers auto-generated
- ✅ **Immutability**: Modelos con Freezed
- ✅ **Single Responsibility**: Cada clase con una única responsabilidad
- ✅ **Atomic Design**: Widgets componibles y reutilizables
- ✅ **Reactive Programming**: Estado reactivo con Riverpod

## 🚀 Tecnologías y Dependencias

### Principales
- **Flutter**: Framework de UI multiplataforma
- **Riverpod** (2.6.1): State management con code generation
- **Freezed** (2.5.7): Modelos inmutables y union types
- **HTTP** (1.2.2): Cliente HTTP para consumir APIs
- **JSON Serializable** (6.8.0): Serialización automática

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

4. **Ejecutar la aplicación**
```bash
# En modo debug
flutter run

# En modo release
flutter run --release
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
- Preparado para sistema de likes

### ✅ Historia 2: Buscador de posts
- TextField expansible en AppBar
- Búsqueda en tiempo real (onChange)
- Filtrado por título y contenido (case-insensitive)
- Banner con contador de resultados
- Mensajes contextuales sin resultados
- Botón para limpiar búsqueda

### 🚧 Historia 3: Navegación a detalle
*(En desarrollo)*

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
```

## 🎨 Diseño y UX

- **Material Design 3**: UI moderna y consistente
- **Tema personalizado**: ColorScheme con deepPurple
- **Cards con elevación**: Mejor jerarquía visual
- **Estados de carga**: Spinners y mensajes informativos
- **Error handling**: Mensajes claros con opción de reintentar
- **Responsive**: Adaptable a diferentes tamaños de pantalla

## 🧪 Testing

```bash
# Ejecutar todos los tests
flutter test

# Tests con cobertura
flutter test --coverage
```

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
```

## 📦 API Utilizada

**JSONPlaceholder** - API REST de prueba
- Posts: `https://jsonplaceholder.typicode.com/posts`
- Comments: `https://jsonplaceholder.typicode.com/comments?postId={id}`

## 👨‍💻 Autor

**Martin444**
- GitHub: [@Martin444](https://github.com/Martin444)

## 📄 Licencia

Este proyecto es una prueba técnica para PinApp.
