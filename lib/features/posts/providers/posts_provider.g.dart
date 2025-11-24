// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$postsHash() => r'51c52bf6ace86adffd8e5c1505a95a352fb638dc';

/// Provider que obtiene la lista de posts desde el repositorio.
/// Se recarga automáticamente cuando se invoca ref.invalidate.
///
/// Copied from [posts].
@ProviderFor(posts)
final postsProvider = AutoDisposeFutureProvider<List<Post>>.internal(
  posts,
  name: r'postsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$postsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PostsRef = AutoDisposeFutureProviderRef<List<Post>>;
String _$filteredPostsHash() => r'0728222a021a16d19b245cee69bb8128f6b8d5bb';

/// Provider que filtra los posts según el query de búsqueda.
/// Busca en título y contenido del post (case insensitive).
///
/// Copied from [filteredPosts].
@ProviderFor(filteredPosts)
final filteredPostsProvider = AutoDisposeFutureProvider<List<Post>>.internal(
  filteredPosts,
  name: r'filteredPostsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredPostsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilteredPostsRef = AutoDisposeFutureProviderRef<List<Post>>;
String _$commentsHash() => r'abaf3ecb1bccc67aafef1a8c4077bb6acd6fdd0f';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Provider que obtiene los comentarios de un post desde código nativo.
/// Usa MethodChannel para invocar código nativo (Android/iOS).
///
/// Copied from [comments].
@ProviderFor(comments)
const commentsProvider = CommentsFamily();

/// Provider que obtiene los comentarios de un post desde código nativo.
/// Usa MethodChannel para invocar código nativo (Android/iOS).
///
/// Copied from [comments].
class CommentsFamily extends Family<AsyncValue<List<Comment>>> {
  /// Provider que obtiene los comentarios de un post desde código nativo.
  /// Usa MethodChannel para invocar código nativo (Android/iOS).
  ///
  /// Copied from [comments].
  const CommentsFamily();

  /// Provider que obtiene los comentarios de un post desde código nativo.
  /// Usa MethodChannel para invocar código nativo (Android/iOS).
  ///
  /// Copied from [comments].
  CommentsProvider call(
    int postId,
  ) {
    return CommentsProvider(
      postId,
    );
  }

  @override
  CommentsProvider getProviderOverride(
    covariant CommentsProvider provider,
  ) {
    return call(
      provider.postId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'commentsProvider';
}

/// Provider que obtiene los comentarios de un post desde código nativo.
/// Usa MethodChannel para invocar código nativo (Android/iOS).
///
/// Copied from [comments].
class CommentsProvider extends AutoDisposeFutureProvider<List<Comment>> {
  /// Provider que obtiene los comentarios de un post desde código nativo.
  /// Usa MethodChannel para invocar código nativo (Android/iOS).
  ///
  /// Copied from [comments].
  CommentsProvider(
    int postId,
  ) : this._internal(
          (ref) => comments(
            ref as CommentsRef,
            postId,
          ),
          from: commentsProvider,
          name: r'commentsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$commentsHash,
          dependencies: CommentsFamily._dependencies,
          allTransitiveDependencies: CommentsFamily._allTransitiveDependencies,
          postId: postId,
        );

  CommentsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postId,
  }) : super.internal();

  final int postId;

  @override
  Override overrideWith(
    FutureOr<List<Comment>> Function(CommentsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CommentsProvider._internal(
        (ref) => create(ref as CommentsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postId: postId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Comment>> createElement() {
    return _CommentsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CommentsProvider && other.postId == postId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CommentsRef on AutoDisposeFutureProviderRef<List<Comment>> {
  /// The parameter `postId` of this provider.
  int get postId;
}

class _CommentsProviderElement
    extends AutoDisposeFutureProviderElement<List<Comment>> with CommentsRef {
  _CommentsProviderElement(super.provider);

  @override
  int get postId => (origin as CommentsProvider).postId;
}

String _$searchQueryHash() => r'fd752643bcaf92eb1acf8ed9bec2d5dc498da1ea';

/// Provider para el query de búsqueda.
/// Permite filtrar posts por título o contenido.
///
/// Copied from [SearchQuery].
@ProviderFor(SearchQuery)
final searchQueryProvider =
    AutoDisposeNotifierProvider<SearchQuery, String>.internal(
  SearchQuery.new,
  name: r'searchQueryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$searchQueryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SearchQuery = AutoDisposeNotifier<String>;
String _$postsLikesHash() => r'a9d83b121e93082b8fb12ffa57172b25c74dc9b4';

/// Provider del notifier de likes.
///
/// Copied from [PostsLikes].
@ProviderFor(PostsLikes)
final postsLikesProvider =
    AutoDisposeNotifierProvider<PostsLikes, Map<int, bool>>.internal(
  PostsLikes.new,
  name: r'postsLikesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$postsLikesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PostsLikes = AutoDisposeNotifier<Map<int, bool>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
