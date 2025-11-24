import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/post_model.dart';
import '../data/models/comment_model.dart';
import '../data/repositories/post_repository.dart';
import '../../../core/platform/comment_channel.dart';

part 'posts_provider.g.dart';

/// Provider que obtiene la lista de posts desde el repositorio.
/// Se recarga automáticamente cuando se invoca ref.invalidate.
@riverpod
Future<List<Post>> posts(PostsRef ref) async {
  final repository = ref.watch(postRepositoryProvider);
  return repository.fetchPosts();
}

/// Provider para el query de búsqueda.
/// Permite filtrar posts por título o contenido.
@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() {
    return '';
  }

  /// Actualiza el query de búsqueda.
  void updateQuery(String query) {
    state = query;
  }

  /// Limpia el query de búsqueda.
  void clearQuery() {
    state = '';
  }
}

/// Provider que filtra los posts según el query de búsqueda.
/// Busca en título y contenido del post (case insensitive).
@riverpod
Future<List<Post>> filteredPosts(FilteredPostsRef ref) async {
  final posts = await ref.watch(postsProvider.future);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();

  if (query.isEmpty) {
    return posts;
  }

  return posts.where((post) {
    final titleMatch = post.title.toLowerCase().contains(query);
    final bodyMatch = post.body.toLowerCase().contains(query);
    return titleMatch || bodyMatch;
  }).toList();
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

/// Provider que obtiene los comentarios de un post desde código nativo.
/// Usa MethodChannel para invocar código nativo (Android/iOS).
@riverpod
Future<List<Comment>> comments(CommentsRef ref, int postId) async {
  return CommentChannel.getComments(postId);
}
