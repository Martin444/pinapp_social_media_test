import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_model.freezed.dart';
part 'comment_model.g.dart';

/// Modelo de datos para un comentario.
///
/// Representa un comentario obtenido desde código nativo mediante MethodChannel.
/// Usa Freezed para inmutabilidad y serialización automática.
@freezed
class Comment with _$Comment {
  const factory Comment({
    required int id,
    required int postId,
    required String name,
    required String email,
    required String body,
  }) = _Comment;

  factory Comment.fromJson(Map<String, dynamic> json) => _$CommentFromJson(json);
}
