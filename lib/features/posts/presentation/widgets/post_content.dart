import 'package:flutter/material.dart';
import '../../data/models/post_model.dart';

/// Widget con el contenido completo del post.
///
/// Componente de nivel "molécula" en atomic design.
/// Presenta el body del post con un formato legible y espaciado adecuado.
class PostContent extends StatelessWidget {
  final Post post;

  const PostContent({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contenido',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            post.body,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.6,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
