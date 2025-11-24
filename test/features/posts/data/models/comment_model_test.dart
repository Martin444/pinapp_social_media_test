import 'package:flutter_test/flutter_test.dart';
import 'package:pinapp_social_media_test/features/posts/data/models/comment_model.dart';

void main() {
  group('Comment Model', () {
    const testComment = Comment(
      id: 1,
      postId: 10,
      name: 'Test Commenter',
      email: 'test@example.com',
      body: 'This is a test comment',
    );

    test('should create a Comment instance with correct values', () {
      expect(testComment.id, 1);
      expect(testComment.postId, 10);
      expect(testComment.name, 'Test Commenter');
      expect(testComment.email, 'test@example.com');
      expect(testComment.body, 'This is a test comment');
    });

    test('should serialize Comment to JSON correctly', () {
      final json = testComment.toJson();

      expect(json['id'], 1);
      expect(json['postId'], 10);
      expect(json['name'], 'Test Commenter');
      expect(json['email'], 'test@example.com');
      expect(json['body'], 'This is a test comment');
    });

    test('should deserialize JSON to Comment correctly', () {
      final json = {
        'id': 2,
        'postId': 20,
        'name': 'JSON Commenter',
        'email': 'json@example.com',
        'body': 'JSON comment body',
      };

      final comment = Comment.fromJson(json);

      expect(comment.id, 2);
      expect(comment.postId, 20);
      expect(comment.name, 'JSON Commenter');
      expect(comment.email, 'json@example.com');
      expect(comment.body, 'JSON comment body');
    });

    test('should create a copy with modified values using copyWith', () {
      final copiedComment = testComment.copyWith(
        name: 'Modified Name',
        body: 'Modified body',
      );

      expect(copiedComment.id, testComment.id);
      expect(copiedComment.postId, testComment.postId);
      expect(copiedComment.name, 'Modified Name');
      expect(copiedComment.email, testComment.email);
      expect(copiedComment.body, 'Modified body');
    });

    test('should maintain equality for identical Comments', () {
      const sameComment = Comment(
        id: 1,
        postId: 10,
        name: 'Test Commenter',
        email: 'test@example.com',
        body: 'This is a test comment',
      );

      expect(testComment, sameComment);
      expect(testComment.hashCode, sameComment.hashCode);
    });

    test('should not be equal for different Comments', () {
      const differentComment = Comment(
        id: 2,
        postId: 10,
        name: 'Test Commenter',
        email: 'test@example.com',
        body: 'This is a test comment',
      );

      expect(testComment, isNot(differentComment));
      expect(testComment.hashCode, isNot(differentComment.hashCode));
    });
  });
}
