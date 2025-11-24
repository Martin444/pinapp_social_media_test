import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/post_model.dart';
import '../../providers/posts_provider.dart';
import '../screens/post_detail_screen.dart';

/// Widget que representa un ítem individual de post en el listado.
///
/// Muestra el título del post y un ícono indicando si tiene like.
/// Navega a PostDetailScreen al hacer tap.
/// Es un componente atómico reutilizable según atomic design.
class PostItem extends ConsumerWidget {
  final Post post;

  const PostItem({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiked = ref.watch(postsLikesProvider)[post.id] ?? post.isLiked;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 0),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        title: Hero(
          tag: 'post-title-${post.id}',
          child: Material(
            color: Colors.transparent,
            child: Text(
              post.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                size: 20,
                color: isLiked ? Colors.red : Colors.grey,
              ),
              const SizedBox(width: 4),
              Text(
                isLiked ? 'Te gusta' : 'Me gusta',
                style: TextStyle(
                  color: isLiked ? Colors.red : Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostDetailScreen(post: post),
            ),
          );
        },
      ),
    );
  }
}
