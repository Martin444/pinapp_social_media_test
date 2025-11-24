import 'package:flutter_test/flutter_test.dart';
import 'package:pinapp_social_media_test/features/posts/data/models/post_model.dart';

void main() {
  group('Post Model', () {
    const testPost = Post(
      id: 1,
      userId: 10,
      title: 'Test Title',
      body: 'Test Body',
      isLiked: false,
    );

    test('should create a Post instance with correct values', () {
      expect(testPost.id, 1);
      expect(testPost.userId, 10);
      expect(testPost.title, 'Test Title');
      expect(testPost.body, 'Test Body');
      expect(testPost.isLiked, false);
    });

    test('should serialize Post to JSON correctly', () {
      final json = testPost.toJson();

      expect(json['id'], 1);
      expect(json['userId'], 10);
      expect(json['title'], 'Test Title');
      expect(json['body'], 'Test Body');
      expect(json['isLiked'], false);
    });

    test('should deserialize JSON to Post correctly', () {
      final json = {
        'id': 2,
        'userId': 20,
        'title': 'JSON Title',
        'body': 'JSON Body',
      };

      final post = Post.fromJson(json);

      expect(post.id, 2);
      expect(post.userId, 20);
      expect(post.title, 'JSON Title');
      expect(post.body, 'JSON Body');
      expect(post.isLiked, false); // Default value
    });

    test('should create a copy with modified values using copyWith', () {
      final copiedPost = testPost.copyWith(
        title: 'Modified Title',
        isLiked: true,
      );

      expect(copiedPost.id, testPost.id);
      expect(copiedPost.userId, testPost.userId);
      expect(copiedPost.title, 'Modified Title');
      expect(copiedPost.body, testPost.body);
      expect(copiedPost.isLiked, true);
    });

    test('should maintain equality for identical Posts', () {
      const samePost = Post(
        id: 1,
        userId: 10,
        title: 'Test Title',
        body: 'Test Body',
        isLiked: false,
      );

      expect(testPost, samePost);
      expect(testPost.hashCode, samePost.hashCode);
    });

    test('should not be equal for different Posts', () {
      const differentPost = Post(
        id: 2,
        userId: 10,
        title: 'Test Title',
        body: 'Test Body',
        isLiked: false,
      );

      expect(testPost, isNot(differentPost));
      expect(testPost.hashCode, isNot(differentPost.hashCode));
    });

    test('should handle isLiked default value', () {
      const postWithoutLike = Post(
        id: 3,
        userId: 30,
        title: 'Title',
        body: 'Body',
      );

      expect(postWithoutLike.isLiked, false);
    });
  });
}
