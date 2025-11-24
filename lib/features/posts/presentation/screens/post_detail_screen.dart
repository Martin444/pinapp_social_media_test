import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/post_model.dart';
import '../../providers/posts_provider.dart';
import '../widgets/post_header.dart';
import '../widgets/post_content.dart';
import '../widgets/comments_section.dart';

/// Pantalla de detalle de un post.
///
/// Muestra información completa del post seleccionado y preparada
/// para mostrar comentarios (Historia 4).
/// Template/página según atomic design que compone widgets modulares.
class PostDetailScreen extends ConsumerWidget {
  final Post post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiked = ref.watch(postsLikesProvider)[post.id] ?? post.isLiked;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Post'),
        backgroundColor: theme.colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              color: isLiked ? Colors.red : null,
            ),
            onPressed: () {
              ref.read(postsLikesProvider.notifier).toggleLike(post.id, isLiked);
            },
            tooltip: isLiked ? 'Quitar me gusta' : 'Me gusta',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con información del post
            PostHeader(post: post, isLiked: isLiked),

            const Divider(height: 1),

            // Contenido del post
            PostContent(post: post),

            const Divider(height: 32, thickness: 8),

            // Sección de comentarios (preparada para Historia 4)
            CommentsSection(post: post),
          ],
        ),
      ),
    );
  }
}
