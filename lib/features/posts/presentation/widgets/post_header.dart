import 'package:flutter/material.dart';
import '../../data/models/post_model.dart';

/// Widget del header con título e información básica del post.
///
/// Componente de nivel "molécula" en atomic design.
/// Muestra el título con Hero animation, metadatos del post (userId, postId)
/// y un chip visual si el post tiene like.
class PostHeader extends StatelessWidget {
  final Post post;
  final bool isLiked;

  const PostHeader({
    super.key,
    required this.post,
    required this.isLiked,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16.0),
      color: theme.colorScheme.primaryContainer.withOpacity(0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título del post con Hero animation
          Hero(
            tag: 'post-title-${post.id}',
            child: Material(
              color: Colors.transparent,
              child: Text(
                post.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Metadatos del post
          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: 18,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
              const SizedBox(width: 4),
              Text(
                'Usuario #${post.userId}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.numbers,
                size: 18,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
              const SizedBox(width: 4),
              Text(
                'Post #${post.id}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const Spacer(),
              if (isLiked)
                Chip(
                  avatar: const Icon(Icons.favorite, size: 16, color: Colors.red),
                  label: const Text('Te gusta'),
                  backgroundColor: Colors.red.withOpacity(0.1),
                  labelStyle: TextStyle(
                    color: Colors.red[700],
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
