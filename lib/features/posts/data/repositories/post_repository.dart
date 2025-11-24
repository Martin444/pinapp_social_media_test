import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/post_model.dart';
import '../../../../core/exceptions/network_exception.dart';
import '../../../../core/config/api_config.dart';

part 'post_repository.g.dart';

/// Repositorio encargado de gestionar la obtención de posts desde la API.
class PostRepository {
  final http.Client _httpClient;

  PostRepository(this._httpClient);

  /// Obtiene la lista completa de posts desde la API.
  ///
  /// Throws [NetworkException] si hay un error en la petición HTTP.
  /// Throws [ParseException] si hay un error al parsear la respuesta.
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await _httpClient
          .get(
        Uri.parse(ApiConfig.postsEndpoint),
        headers: ApiConfig.defaultHeaders,
      )
          .timeout(
        ApiConfig.timeout,
        onTimeout: () {
          throw NetworkException('Timeout al obtener posts');
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Post.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw NetworkException(
          'Error al obtener posts',
          response.statusCode,
        );
      }
    } catch (e) {
      if (e is NetworkException) rethrow;
      throw NetworkException('Error de conexión: ${e.toString()}');
    }
  }
}

/// Provider del cliente HTTP.
@riverpod
http.Client httpClient(HttpClientRef ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
}

/// Provider del repositorio de posts.
@riverpod
PostRepository postRepository(PostRepositoryRef ref) {
  return PostRepository(ref.watch(httpClientProvider));
}
