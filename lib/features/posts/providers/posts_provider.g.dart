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
