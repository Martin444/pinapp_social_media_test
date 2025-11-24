import 'package:flutter/services.dart';
import '../../features/posts/data/models/comment_model.dart';

/// Canal de comunicación con código nativo para obtener comentarios.
///
/// Usa MethodChannel para invocar código nativo (Android/iOS) que hace
/// la petición HTTP a JSONPlaceholder y devuelve los comentarios.
class CommentChannel {
  static const MethodChannel _channel = MethodChannel('com.pinapp.social/comments');

  /// Obtiene los comentarios de un post desde código nativo.
  ///
  /// [postId] - ID del post del cual obtener comentarios
  /// Returns: Lista de comentarios del post
  /// Throws: [PlatformException] si hay error en código nativo
  static Future<List<Comment>> getComments(int postId) async {
    try {
      final List<dynamic> result = await _channel.invokeMethod(
        'getComments',
        {'postId': postId},
      );

      return result.map((json) => Comment.fromJson(Map<String, dynamic>.from(json))).toList();
    } on PlatformException catch (e) {
      throw Exception('Error al obtener comentarios desde código nativo: ${e.message}');
    } catch (e) {
      throw Exception('Error al procesar comentarios: $e');
    }
  }
}
