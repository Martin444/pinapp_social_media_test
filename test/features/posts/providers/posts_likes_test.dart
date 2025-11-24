import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_social_media_test/features/posts/providers/posts_provider.dart';

void main() {
  group('PostsLikes Provider', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('should initialize with empty state', () {
      final state = container.read(postsLikesProvider);
      expect(state, isEmpty);
    });

    test('should toggle like from false to true', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // Toggle like for post ID 1
      notifier.toggleLike(1, false);

      final state = container.read(postsLikesProvider);
      expect(state[1], true);
    });

    test('should toggle like from true to false', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // First toggle: false -> true
      notifier.toggleLike(1, false);
      expect(container.read(postsLikesProvider)[1], true);

      // Second toggle: true -> false
      notifier.toggleLike(1, true);
      expect(container.read(postsLikesProvider)[1], false);
    });

    test('should handle multiple posts independently', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // Toggle likes for different posts
      notifier.toggleLike(1, false);
      notifier.toggleLike(2, false);
      notifier.toggleLike(3, false);

      final state = container.read(postsLikesProvider);
      expect(state[1], true);
      expect(state[2], true);
      expect(state[3], true);
    });

    test('should only affect the specified post when toggling', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // Like post 1 and 2
      notifier.toggleLike(1, false);
      notifier.toggleLike(2, false);

      // Unlike post 1
      notifier.toggleLike(1, true);

      final state = container.read(postsLikesProvider);
      expect(state[1], false);
      expect(state[2], true); // Post 2 should not be affected
    });

    test('should return false for isLiked when post is not in state', () {
      final notifier = container.read(postsLikesProvider.notifier);

      final isLiked = notifier.isLiked(999);
      expect(isLiked, false);
    });

    test('should return true for isLiked when post has like', () {
      final notifier = container.read(postsLikesProvider.notifier);

      notifier.toggleLike(1, false);

      final isLiked = notifier.isLiked(1);
      expect(isLiked, true);
    });

    test('should return false for isLiked when post has been unliked', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // Like and then unlike
      notifier.toggleLike(1, false);
      notifier.toggleLike(1, true);

      final isLiked = notifier.isLiked(1);
      expect(isLiked, false);
    });

    test('should maintain state across multiple operations', () {
      final notifier = container.read(postsLikesProvider.notifier);

      // Complex sequence of operations
      notifier.toggleLike(1, false); // Like post 1
      notifier.toggleLike(2, false); // Like post 2
      notifier.toggleLike(1, true); // Unlike post 1
      notifier.toggleLike(3, false); // Like post 3
      notifier.toggleLike(2, true); // Unlike post 2

      final state = container.read(postsLikesProvider);
      expect(state[1], false);
      expect(state[2], false);
      expect(state[3], true);
    });
  });
}
