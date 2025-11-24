import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/post_model.dart';
import '../data/repositories/post_repository.dart';

part 'posts_provider.g.dart';

/// Provider que obtiene la lista de posts desde el repositorio.
/// Se recarga automáticamente cuando se invoca ref.invalidate.
@riverpod
Future<List<Post>> posts(PostsRef ref) async {
  final repository = ref.watch(postRepositoryProvider);
  return repository.fetchPosts();
}

/// StateNotifier para gestionar el estado de los likes de los posts.
class PostsLikesNotifier extends Notifier<Map<int, bool>> {
  @override
  Map<int, bool> build() {
    return {};
  }

  /// Alterna el estado de like de un post específico.
  void toggleLike(int postId, bool currentState) {
    state = {
      ...state,
      postId: !currentState,
    };
  }

  /// Verifica si un post tiene like.
  bool isLiked(int postId) {
    return state[postId] ?? false;
  }
}

/// Provider del notifier de likes.
@riverpod
class PostsLikes extends _$PostsLikes {
  @override
  Map<int, bool> build() {
    return {};
  }

  /// Alterna el estado de like de un post específico.
  void toggleLike(int postId, bool currentState) {
    state = {
      ...state,
      postId: !currentState,
    };
  }

  /// Verifica si un post tiene like.
  bool isLiked(int postId) {
    return state[postId] ?? false;
  }
}
