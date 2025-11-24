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
