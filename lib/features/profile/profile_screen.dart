import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/premium_badge.dart';
import '../../data/mock/mock_users.dart';
import '../../features/auth/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user ?? MockUsers.currentUser;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;
    final goldColor =
        isDark ? AppColors.darkPremiumGold : AppColors.lightPremiumGold;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header with gradient background
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                  24, MediaQuery.of(context).padding.top + 20, 24, 28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    accent.withValues(alpha: 0.15),
                    accent.withValues(alpha: 0.05),
                    Theme.of(context).scaffoldBackgroundColor,
                  ],
                ),
              ),
              child: Column(
                children: [
                  // Avatar with ring
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: user.isPremium
                            ? [goldColor, goldColor.withValues(alpha: 0.6)]
                            : [accent, accent.withValues(alpha: 0.5)],
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 46,
                      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                      child: CircleAvatar(
                        radius: 43,
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        child: user.avatarUrl != null
                            ? ClipOval(
                                child: AppImage(
                                  imageUrl: user.avatarUrl,
                                  width: 86,
                                  height: 86,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Text(
                                user.name.isNotEmpty
                                    ? user.name[0].toUpperCase()
                                    : '?',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(user.name,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  if (user.email != null) ...[
                    const SizedBox(height: 4),
                    Text(user.email!,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                  if (user.isPremium) ...[
                    const SizedBox(height: 10),
                    const PremiumBadge(showLabel: true),
                  ],
                ],
              ),
            ),

            // Reading stats cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _StatCard(
                    icon: Icons.auto_stories_rounded,
                    value: '47',
                    label: 'Stories',
                    color: accent,
                  ),
                  const SizedBox(width: 10),
                  _StatCard(
                    icon: Icons.timer_outlined,
                    value: '5.3h',
                    label: 'Read Time',
                    color: AppColors.wellnessCool,
                  ),
                  const SizedBox(width: 10),
                  _StatCard(
                    icon: Icons.bookmark_rounded,
                    value: '12',
                    label: 'Saved',
                    color: AppColors.travelEarthy,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Menu section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _MenuCard(
                    children: [
                      _MenuTile(
                        icon: Icons.person_outline_rounded,
                        title: 'Edit Profile',
                        onTap: () {},
                      ),
                      if (!user.isPremium)
                        _MenuTile(
                          icon: Icons.workspace_premium_rounded,
                          title: 'Go Premium',
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  goldColor,
                                  goldColor.withValues(alpha: 0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text('PRO',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 10)),
                          ),
                          onTap: () {},
                        ),
                      _MenuTile(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        onTap: () => context.push(RouteNames.settings),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _MenuCard(
                    children: [
                      _MenuTile(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & Support',
                        onTap: () {},
                      ),
                      _MenuTile(
                        icon: Icons.info_outline_rounded,
                        title: 'About News Brahma',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _MenuCard(
                    children: [
                      _MenuTile(
                        icon: Icons.logout_rounded,
                        title: 'Logout',
                        isDestructive: true,
                        onTap: () {
                          ref.read(authProvider.notifier).logout();
                          context.go(RouteNames.login);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withValues(alpha: 0.15),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(height: 10),
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label,
                style: Theme.of(context).textTheme.labelSmall,
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final List<Widget> children;

  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Divider(
                height: 1,
                indent: 52,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black.withValues(alpha: 0.06),
              ),
          ],
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final bool isDestructive;
  final VoidCallback? onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.isDestructive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : null;

    return ListTile(
      leading: Icon(icon, color: color, size: 22),
      title: Text(title,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: color, fontWeight: FontWeight.w500)),
      trailing: trailing ??
          Icon(Icons.chevron_right_rounded,
              size: 20, color: Theme.of(context).textTheme.labelSmall?.color),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}
