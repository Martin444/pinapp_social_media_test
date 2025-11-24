/// Caso de prueba manual para validar Historia 6: Sincronización de Likes
///
/// Este documento describe los pasos para verificar que la sincronización
/// de likes funciona correctamente entre el listado y la pantalla de detalle.

## ✅ Validación Historia 6: Sincronización de Likes

### Objetivo
Verificar que el estado de like de un post se sincroniza automáticamente
entre la pantalla de listado (PostListScreen) y la pantalla de detalle (PostDetailScreen).

### Arquitectura de Sincronización

**Provider Global:** `postsLikesProvider`
- Tipo: `Map<int, bool>` (postId → isLiked)
- Alcance: Global en toda la aplicación
- Reactivo: Cambios notifican automáticamente a todos los listeners

**Consumidores del Provider:**
1. `PostItem` (widget del listado)
   - Lee: `ref.watch(postsLikesProvider)[post.id]`
   - Se reconstruye automáticamente cuando cambia el estado

2. `PostDetailScreen` (pantalla de detalle)
   - Lee: `ref.watch(postsLikesProvider)[widget.post.id]`
   - Escribe: `ref.read(postsLikesProvider.notifier).toggleLike()`

3. `PostHeader` (widget del detalle)
   - Recibe `isLiked` como prop
   - Muestra chip "Te gusta" cuando está activo

### Casos de Prueba

#### Caso 1: Like desde el listado
**Pasos:**
1. Abrir la aplicación (PostListScreen)
2. Observar el ícono de like de un post específico (debe estar gris/outlined)
3. Navegar al detalle del mismo post
4. Verificar que el botón de like en el AppBar está en el mismo estado (gris/outlined)
5. Regresar al listado
6. Hacer like en el post desde el listado (ícono debe cambiar a rojo/filled)
7. Navegar nuevamente al detalle
8. **✅ Verificar:** El botón de like en el AppBar ahora está rojo/filled
9. **✅ Verificar:** El chip "Te gusta" aparece en el PostHeader

**Resultado Esperado:**
- El estado de like persiste al navegar entre pantallas
- El cambio se refleja inmediatamente en todas las vistas

#### Caso 2: Like desde el detalle
**Pasos:**
1. Desde el listado, identificar un post sin like (ícono gris)
2. Navegar al detalle del post
3. Hacer tap en el botón de like del AppBar
4. **✅ Verificar:** Animación de escala (1.0 → 1.3 → 1.0)
5. **✅ Verificar:** Ícono cambia a rojo filled
6. **✅ Verificar:** Aparece chip "Te gusta" en PostHeader
7. Regresar al listado usando el botón back
8. **✅ Verificar:** El ícono del post en el listado ahora está rojo/filled
9. **✅ Verificar:** El texto cambió de "Me gusta" a "Te gusta"

**Resultado Esperado:**
- El cambio en detalle se sincroniza automáticamente al listado
- La animación proporciona feedback visual inmediato
- Estado persiste al regresar

#### Caso 3: Toggle múltiple
**Pasos:**
1. Desde el listado, dar like a 3 posts diferentes
2. Navegar al detalle del primer post con like
3. Quitar el like desde el detalle
4. Navegar al segundo post con like (sin volver al listado)
5. **✅ Verificar:** El segundo post mantiene su like
6. Regresar al listado
7. **✅ Verificar:** Primer post ya no tiene like
8. **✅ Verificar:** Segundo y tercer post mantienen sus likes

**Resultado Esperado:**
- Estados independientes por post (Map con postId como key)
- Cambios no afectan otros posts
- Sincronización precisa por ID

#### Caso 4: Like con búsqueda activa
**Pasos:**
1. Realizar una búsqueda que filtre posts
2. Dar like a un post visible en los resultados
3. Limpiar la búsqueda
4. **✅ Verificar:** El post mantiene el like en el listado completo
5. Volver a buscar el post
6. **✅ Verificar:** El like persiste en los resultados filtrados
7. Navegar al detalle del post
8. **✅ Verificar:** El like está activo en el detalle

**Resultado Esperado:**
- El estado de likes es independiente del filtro de búsqueda
- filteredPosts usa el mismo postsLikesProvider
- Sincronización funciona con posts filtrados

### Implementación Técnica

```dart
// Provider global de likes
@riverpod
class PostsLikes extends _$PostsLikes {
  @override
  Map<int, bool> build() {
    return {}; // Estado inicial vacío
  }

  void toggleLike(int postId, bool currentState) {
    state = {
      ...state,
      postId: !currentState, // Toggle del estado
    };
  }
}

// Consumo en PostItem (listado)
final isLiked = ref.watch(postsLikesProvider)[post.id] ?? post.isLiked;

// Consumo en PostDetailScreen (detalle)
final isLiked = ref.watch(postsLikesProvider)[widget.post.id] ?? widget.post.isLiked;
```

### Características de Sincronización

✅ **Reactivo:** Usa `ref.watch()` para escuchar cambios
✅ **Inmediato:** Cambios se propagan sin delay
✅ **Bidireccional:** Funciona desde listado ↔ detalle
✅ **Independiente:** Cada post tiene su propio estado (key = postId)
✅ **Persistente:** Estado se mantiene durante navegación
✅ **Fallback:** Usa `post.isLiked` inicial si no hay override

### Limitaciones Conocidas

⚠️ **Persistencia:** Los likes se pierden al cerrar la aplicación
- Para persistencia real, se necesitaría:
  - SharedPreferences para almacenamiento local
  - API backend para sincronización en la nube
  - Hive/Isar para base de datos local

⚠️ **Scope:** Los likes son por sesión de la aplicación
- Si se reinicia la app, los likes vuelven al estado inicial del API

### Conclusión

**Historia 6: Sincronización de Likes - ✅ COMPLETADA**

La sincronización funciona perfectamente mediante:
1. Provider global compartido (`postsLikesProvider`)
2. Riverpod reactivity con `ref.watch()`
3. Estado tipo Map para independencia por post
4. Fallback a `post.isLiked` para valor inicial
5. Feedback visual en ambas pantallas

**Cumple con los requisitos:**
- ✅ Like desde listado se refleja en detalle
- ✅ Like desde detalle se refleja en listado
- ✅ Estado sincronizado automáticamente
- ✅ Sin necesidad de refresh manual
- ✅ Funcionamiento robusto y predecible
