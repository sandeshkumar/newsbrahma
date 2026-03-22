import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/providers/repository_providers.dart';
import '../../data/models/notification_model.dart';

final _notificationsProvider =
    FutureProvider<List<NotificationModel>>((ref) {
  return ref.read(notificationRepositoryProvider).getNotifications('user-1');
});

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  IconData _iconForType(String type) {
    return switch (type) {
      'trending' => Icons.trending_up,
      'new_story' => Icons.auto_stories,
      'comment' => Icons.chat_bubble_outline,
      'subscription' => Icons.workspace_premium,
      'digest' => Icons.today,
      _ => Icons.notifications_outlined,
    };
  }

  Color _colorForType(String type, bool isDark) {
    return switch (type) {
      'trending' => AppColors.foodWarm,
      'new_story' => isDark ? AppColors.darkAccent : AppColors.lightAccent,
      'comment' => AppColors.wellnessCool,
      'subscription' =>
        isDark ? AppColors.darkPremiumGold : AppColors.lightPremiumGold,
      'digest' => AppColors.travelEarthy,
      _ => AppColors.techBlue,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(_notificationsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications',
            style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          TextButton(
            onPressed: () {
              ref
                  .read(notificationRepositoryProvider)
                  .markAllAsRead('user-1');
              ref.invalidate(_notificationsProvider);
            },
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: notificationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (notifications) {
          if (notifications.isEmpty) {
            return const Center(child: Text('No notifications'));
          }

          // Group by date
          final today = <NotificationModel>[];
          final earlier = <NotificationModel>[];
          final now = DateTime.now();

          for (final n in notifications) {
            final created = n.createdAt ?? now;
            if (now.difference(created).inHours < 24) {
              today.add(n);
            } else {
              earlier.add(n);
            }
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              if (today.isNotEmpty) ...[
                _SectionHeader(title: 'Today'),
                ...today.map((n) => _NotificationTile(
                      notification: n,
                      icon: _iconForType(n.type),
                      color: _colorForType(n.type, isDark),
                      onTap: () {
                        ref
                            .read(notificationRepositoryProvider)
                            .markAsRead(n.id);
                        if (n.actionUrl != null) {
                          context.push(n.actionUrl!);
                        }
                      },
                    )),
              ],
              if (earlier.isNotEmpty) ...[
                _SectionHeader(title: 'Earlier'),
                ...earlier.map((n) => _NotificationTile(
                      notification: n,
                      icon: _iconForType(n.type),
                      color: _colorForType(n.type, isDark),
                      onTap: () {
                        if (n.actionUrl != null) {
                          context.push(n.actionUrl!);
                        }
                      },
                    )),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationModel notification;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _NotificationTile({
    required this.notification,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
      title: Text(
        notification.title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight:
                  notification.isRead ? FontWeight.w400 : FontWeight.w700,
            ),
      ),
      subtitle: Text(
        notification.body,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: notification.isRead
          ? null
          : Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
    );
  }
}
