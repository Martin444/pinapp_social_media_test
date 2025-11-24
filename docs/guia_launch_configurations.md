# 🚀 Guía de Configuraciones de Launch en VS Code

## 📋 Configuraciones Disponibles

Este proyecto incluye múltiples configuraciones de ejecución en `.vscode/launch.json` para facilitar el desarrollo en diferentes ambientes.

### 🎯 Configuraciones por Ambiente

#### 1. 🚀 Development (Default)
- **Ambiente**: Desarrollo
- **Modo**: Debug
- **Archivo .env**: `.env.development`
- **Uso**: Desarrollo diario con backend local
- **Logs**: Activados
- **Hot Reload**: ✅ Sí

#### 2. 🧪 Development (Debug)
- **Ambiente**: Desarrollo
- **Modo**: Debug explícito
- **Uso**: Para debugging detallado
- **DevTools**: ✅ Completos

#### 3. 🔧 Development (Profile)
- **Ambiente**: Desarrollo
- **Modo**: Profile
- **Uso**: Análisis de rendimiento en desarrollo
- **Hot Reload**: ⚠️ Limitado

#### 4. 🏭 Production
- **Ambiente**: Producción
- **Modo**: Debug
- **Archivo .env**: `.env.production`
- **Uso**: Testing de configuración de producción
- **Logs**: Desactivados
- **Hot Reload**: ✅ Sí

#### 5. 🏭 Production (Profile)
- **Ambiente**: Producción
- **Modo**: Profile
- **Uso**: Análisis de rendimiento en configuración productiva
- **Optimizaciones**: Parciales

#### 6. 🏭 Production (Release)
- **Ambiente**: Producción
- **Modo**: Release
- **Uso**: Testing de build de producción
- **Optimizaciones**: ✅ Completas
- **Hot Reload**: ❌ No disponible

#### 7. 🎯 Staging
- **Ambiente**: Staging
- **Modo**: Debug
- **Archivo .env**: `.env.staging`
- **Uso**: Testing en ambiente de pre-producción

#### 8. 📱 Current Device (Default Env)
- **Ambiente**: Por defecto (.env)
- **Modo**: Debug
- **Uso**: Rápido para testing sin ambiente específico

## 🎮 Cómo Usar

### Desde VS Code

1. **Abrir panel de Debug**: 
   - Presiona `F5` o
   - Ve a `Run > Start Debugging` o
   - Click en el ícono de Play en la barra lateral

2. **Seleccionar configuración**:
   - En el dropdown superior, selecciona el ambiente deseado
   - Ejemplo: "🚀 Development (Default)"

3. **Iniciar**:
   - Presiona `F5` o click en el botón verde de Play
   - La app se ejecutará con el ambiente seleccionado

### Desde Terminal

También puedes ejecutar con argumentos específicos:

```bash
# Development
flutter run --dart-define=ENVIRONMENT=development

# Production
flutter run --dart-define=ENVIRONMENT=production

# Staging
flutter run --dart-define=ENVIRONMENT=staging
```

## 🔧 Personalización

### Agregar Nueva Configuración

Edita `.vscode/launch.json` y agrega:

```json
{
    "name": "🌟 Mi Configuración",
    "request": "launch",
    "type": "dart",
    "program": "lib/main.dart",
    "args": [
        "--dart-define=ENVIRONMENT=mi_ambiente"
    ],
    "flutterMode": "debug"
}
```

### Variables Dart-Define Disponibles

- `ENVIRONMENT`: Especifica qué archivo .env cargar
  - Valores: `development`, `staging`, `production`
  - Por defecto: `development`

## 📊 Tabla de Modos de Flutter

| Modo | Hot Reload | JIT/AOT | Optimización | Uso |
|------|------------|---------|--------------|-----|
| **Debug** | ✅ | JIT | ❌ | Desarrollo diario |
| **Profile** | ⚠️ | AOT | Parcial | Análisis de rendimiento |
| **Release** | ❌ | AOT | ✅ | Build final de producción |

## 🎯 Recomendaciones por Escenario

### Desarrollo Diario
**Usar**: 🚀 Development (Default)
- Cambios rápidos con hot reload
- Backend local
- Logs completos

### Testing de Features
**Usar**: 🧪 Development (Debug)
- Debugging detallado
- Breakpoints activos
- Inspección de estado

### Optimización de Rendimiento
**Usar**: 🔧 Development (Profile)
- Medir FPS
- Detectar jank
- Timeline recording

### Testing Pre-Producción
**Usar**: 🎯 Staging
- Configuración similar a producción
- API de staging
- Testing de integración

### Validación Final
**Usar**: 🏭 Production (Release)
- Testing de build optimizado
- Validar APK/IPA final
- Performance real

## 🔍 Verificar Configuración Activa

Cuando la app esté ejecutándose, puedes ver la configuración actual:

1. **En la consola de Flutter**:
   ```
   ═════════════════════════════════════
   API Configuration
   ═════════════════════════════════════
   Base URL: https://api.ejemplo.com
   API Version: v1
   Timeout: 30s
   Connection Timeout: 10s
   Network Logs: false
   ═════════════════════════════════════
   ```

2. **En la app (modo debug)**:
   - Abre el menú hamburger
   - Busca "Configuración Actual"
   - Expande para ver todos los detalles

## 🐛 Troubleshooting

### Problema: Variables de entorno no se cargan

**Solución**:
1. Verifica que el archivo `.env.[ambiente]` existe
2. Ejecuta `flutter clean`
3. Ejecuta `flutter pub get`
4. Reinicia VS Code

### Problema: Hot reload no funciona en Profile/Release

**Esperado**: Hot reload no está disponible en estos modos
**Solución**: Usa modo Debug para desarrollo activo

### Problema: Diferencias entre ambientes

**Solución**:
1. Revisa el contenido de cada archivo `.env.*`
2. Usa el widget `ConfigInfoWidget` para verificar valores cargados
3. Compara con `.env.example`

## 📱 Testing en Dispositivos

### Android
```bash
# Listar dispositivos
flutter devices

# Ejecutar en dispositivo específico
flutter run -d [device-id] --dart-define=ENVIRONMENT=production
```

### iOS (macOS)
```bash
# Ejecutar en simulador
flutter run -d "iPhone 14 Pro" --dart-define=ENVIRONMENT=staging
```

### Chrome (Web)
```bash
# Ejecutar en Chrome
flutter run -d chrome --dart-define=ENVIRONMENT=development
```

## 🔗 Referencias

- [VS Code Launch Configurations](https://code.visualstudio.com/docs/editor/debugging#_launch-configurations)
- [Flutter Build Modes](https://docs.flutter.dev/testing/build-modes)
- [Dart Defines](https://docs.flutter.dev/deployment/flavors)
- [Documentación de Variables de Entorno](./configuracion_variables_entorno.md)

---

**💡 Tip**: Usa atajos de teclado para mayor productividad:
- `F5`: Start Debugging
- `Ctrl+F5`: Run Without Debugging
- `Shift+F5`: Stop Debugging
- `Ctrl+Shift+F5`: Restart Debugging
