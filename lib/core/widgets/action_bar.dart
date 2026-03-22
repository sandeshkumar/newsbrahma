import 'package:flutter/material.dart';
import '../utils/haptic_utils.dart';
import '../extensions/num_extensions.dart';

class ActionBar extends StatelessWidget {
  final bool isLiked;
  final bool isBookmarked;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onBookmark;
  final VoidCallback? onShare;
  final Color? iconColor;

  const ActionBar({
    super.key,
    this.isLiked = false,
    this.isBookmarked = false,
    this.likeCount = 0,
    this.commentCount = 0,
    this.shareCount = 0,
    this.onLike,
    this.onComment,
    this.onBookmark,
    this.onShare,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? Theme.of(context).colorScheme.onSurface;

    return Row(
      children: [
        _ActionButton(
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          color: isLiked ? Colors.red : color,
          label: likeCount > 0 ? likeCount.compact : null,
          onTap: () {
            HapticUtils.light();
            onLike?.call();
          },
        ),
        const SizedBox(width: 16),
        _ActionButton(
          icon: Icons.chat_bubble_outline,
          color: color,
          label: commentCount > 0 ? commentCount.compact : null,
          onTap: () {
            HapticUtils.light();
            onComment?.call();
          },
        ),
        const Spacer(),
        _ActionButton(
          icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          color: isBookmarked
              ? Theme.of(context).colorScheme.primary
              : color,
          onTap: () {
            HapticUtils.medium();
            onBookmark?.call();
          },
        ),
        const SizedBox(width: 16),
        _ActionButton(
          icon: Icons.share_outlined,
          color: color,
          onTap: () {
            HapticUtils.light();
            onShare?.call();
          },
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String? label;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: color),
          if (label != null) ...[
            const SizedBox(width: 4),
            Text(
              label!,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: color,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
