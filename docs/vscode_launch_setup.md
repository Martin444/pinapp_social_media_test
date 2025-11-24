# 🎯 Configuración de Launch en VS Code - Resumen

## ✅ Configuraciones Creadas

Se han agregado **8 configuraciones de launch** en `.vscode/launch.json`:

### 🔵 Desarrollo (3 configuraciones)
1. **🚀 Development (Default)** - Desarrollo diario con hot reload
2. **🧪 Development (Debug)** - Debug detallado
3. **🔧 Development (Profile)** - Análisis de rendimiento en dev

### 🟠 Staging (1 configuración)
4. **🎯 Staging** - Pre-producción para testing

### 🔴 Producción (3 configuraciones)
5. **🏭 Production** - Testing con config de producción
6. **🏭 Production (Profile)** - Análisis de rendimiento en prod
7. **🏭 Production (Release)** - Build optimizado final

### ⚪ Por Defecto (1 configuración)
8. **📱 Current Device (Default Env)** - Ejecución rápida sin ambiente específico

## 🚀 Cómo Usar en VS Code

### Método Visual
1. Abre el panel de Debug (`F5` o Click en el ícono de Play)
2. En el dropdown superior, selecciona el ambiente deseado
3. Presiona `F5` para iniciar

### Selección Rápida
```
F5 → Dropdown → Seleccionar ambiente → Enter
```

### Atajos de Teclado
- `F5` - Start Debugging
- `Ctrl+F5` - Run Without Debugging  
- `Shift+F5` - Stop
- `Ctrl+Shift+F5` - Restart

## 📋 Archivos de Configuración Relacionados

| Archivo | Propósito | Estado |
|---------|-----------|--------|
| `.vscode/launch.json` | Configuraciones de VS Code | ✅ Actualizado |
| `.env` | Variables activas | ✅ Configurado |
| `.env.development` | Config desarrollo | ✅ Creado |
| `.env.staging` | Config staging | ✅ Creado |
| `.env.production` | Config producción | ✅ Creado |
| `.env.example` | Plantilla documentada | ✅ Creado |

## 🎨 Emojis por Ambiente

Los emojis en los nombres ayudan a identificar rápidamente cada configuración:

- 🚀 = Development (Desarrollo)
- 🧪 = Debug (Depuración)
- 🔧 = Profile (Análisis)
- 🎯 = Staging (Pruebas)
- 🏭 = Production (Producción)
- 📱 = Default (Por defecto)

## 🔄 Variables Dart-Define

Cada configuración usa `--dart-define=ENVIRONMENT=<valor>`:

```dart
// En el código se accede así:
const envString = String.fromEnvironment(
  'ENVIRONMENT',
  defaultValue: 'development',
);
```

## 📊 Comparativa de Configuraciones

| Config | Ambiente | Modo | Hot Reload | Logs | Uso Principal |
|--------|----------|------|------------|------|---------------|
| 🚀 Dev (Default) | development | debug | ✅ | ✅ | Desarrollo diario |
| 🧪 Dev (Debug) | development | debug | ✅ | ✅ | Debugging detallado |
| 🔧 Dev (Profile) | development | profile | ⚠️ | ✅ | Performance dev |
| 🎯 Staging | staging | debug | ✅ | ✅ | Testing pre-prod |
| 🏭 Prod | production | debug | ✅ | ❌ | Testing config prod |
| 🏭 Prod (Profile) | production | profile | ⚠️ | ❌ | Performance prod |
| 🏭 Prod (Release) | production | release | ❌ | ❌ | Build final |
| 📱 Default | .env | debug | ✅ | - | Quick testing |

## 🎯 Recomendaciones de Uso

### Para Desarrollo Normal
**Usa**: 🚀 Development (Default)
- Hot reload completo
- Backend local
- Logs activados
- Configuración flexible

### Para Debugging
**Usa**: 🧪 Development (Debug)
- Breakpoints activos
- Inspección de variables
- Step debugging

### Para Optimización
**Usa**: 🔧 Development (Profile)
- DevTools Timeline
- FPS monitoring
- Memory profiling

### Para Testing de Integración
**Usa**: 🎯 Staging
- API de staging
- Configuración intermedia
- Testing con datos reales

### Para Validación Final
**Usa**: 🏭 Production (Release)
- Build optimizado
- Performance real
- Testing de APK/IPA

## 💡 Tips y Trucos

### Cambiar Rápido de Configuración
- Usa el dropdown sin cerrar la sesión actual
- VS Code recordará la última configuración usada

### Ver Logs de Configuración
Al iniciar en modo debug verás:
```
═════════════════════════════════════
API Configuration
═════════════════════════════════════
Base URL: https://api-staging.pinapp.com
API Version: v1
Timeout: 30s
...
```

### Verificar Ambiente en la App
Si DEBUG_MODE está en true, verás el widget de configuración expandible

### Ejecutar desde Terminal
Si prefieres terminal en vez de VS Code:
```powershell
# Development
flutter run --dart-define=ENVIRONMENT=development

# Staging  
flutter run --dart-define=ENVIRONMENT=staging

# Production
flutter run --dart-define=ENVIRONMENT=production
```

## 🔗 Documentación Relacionada

- [Guía Completa de Launch Configurations](./guia_launch_configurations.md)
- [Configuración de Variables de Entorno](./configuracion_variables_entorno.md)
- [Resumen de Implementación](./resumen_implementacion_config.md)

## ✨ Beneficios de esta Configuración

1. ✅ **Switch instantáneo** entre ambientes desde VS Code
2. ✅ **No necesitas editar** archivos .env manualmente
3. ✅ **Nombres descriptivos** con emojis para fácil identificación
4. ✅ **Configuraciones optimizadas** para cada escenario
5. ✅ **Compatibilidad total** con Flutter DevTools
6. ✅ **Soporte para todos** los modos de Flutter

---

**🎉 ¡Configuración lista para usar!**

Ahora puedes cambiar entre ambientes con un solo click desde VS Code.
