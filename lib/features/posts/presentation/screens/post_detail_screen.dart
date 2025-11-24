import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/post_model.dart';
import '../../providers/posts_provider.dart';
import '../widgets/post_header.dart';
import '../widgets/post_content.dart';
import '../widgets/comments_section.dart';

/// Pantalla de detalle de un post.
///
/// Muestra información completa del post seleccionado con comentarios nativos.
/// Incluye funcionalidad de like sincronizada con el listado (Historia 5).
/// Template/página según atomic design que compone widgets modulares.
class PostDetailScreen extends ConsumerStatefulWidget {
  final Post post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  ConsumerState<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends ConsumerState<PostDetailScreen> with SingleTickerProviderStateMixin {
  late AnimationController _likeAnimationController;
  late Animation<double> _likeScaleAnimation;

  @override
  void initState() {
    super.initState();
    _likeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _likeScaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _likeAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _likeAnimationController.dispose();
    super.dispose();
  }

  void _handleLikeTap(bool currentIsLiked) {
    ref.read(postsLikesProvider.notifier).toggleLike(widget.post.id, currentIsLiked);

    // Animar el botón de like
    _likeAnimationController.forward().then((_) {
      _likeAnimationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isLiked = ref.watch(postsLikesProvider)[widget.post.id] ?? widget.post.isLiked;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Post'),
        backgroundColor: theme.colorScheme.inversePrimary,
        actions: [
          ScaleTransition(
            scale: _likeScaleAnimation,
            child: IconButton(
              icon: Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                color: isLiked ? Colors.red : null,
              ),
              onPressed: () => _handleLikeTap(isLiked),
              tooltip: isLiked ? 'Quitar me gusta' : 'Me gusta',
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con información del post
            PostHeader(post: widget.post, isLiked: isLiked),

            const Divider(height: 1),

            // Contenido del post
            PostContent(post: widget.post),

            const Divider(height: 32, thickness: 8),

            // Sección de comentarios
            CommentsSection(post: widget.post),
          ],
        ),
      ),
    );
  }
}
