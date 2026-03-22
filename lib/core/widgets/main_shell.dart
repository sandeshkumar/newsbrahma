import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../router/route_names.dart';
import '../../shared/providers/connectivity_provider.dart';
import '../../shared/providers/home_reading_mode_provider.dart';

/// Height of the bottom navigation bar (icons only, no labels).
const double kBottomNavHeight = 56.0;

class MainShell extends ConsumerWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith(RouteNames.home)) return 0;
    if (location.startsWith(RouteNames.categories)) return 1;
    if (location.startsWith(RouteNames.search)) return 2;
    if (location.startsWith(RouteNames.bookmarks)) return 3;
    if (location.startsWith(RouteNames.profile)) return 4;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(RouteNames.home);
      case 1:
        context.go(RouteNames.categories);
      case 2:
        context.go(RouteNames.search);
      case 3:
        context.go(RouteNames.bookmarks);
      case 4:
        context.go(RouteNames.profile);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOffline = ref.watch(connectivityProvider).whenOrNull(
          data: (connected) => !connected,
        ) ??
        false;

    final isReadingMode = ref.watch(homeReadingModeProvider);
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final navTotalHeight = kBottomNavHeight + bottomPadding;

    return Scaffold(
      body: Stack(
        children: [
          // Layer 1: Bottom nav bar — always at the bottom, behind content
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: navTotalHeight,
            child: _BottomNav(
              currentIndex: _currentIndex(context),
              onTap: (index) => _onTap(context, index),
            ),
          ),
          // Layer 2: Child content — fills screen, with bottom padding
          // when NOT in reading mode so it sits above the nav bar.
          // In reading mode, no bottom padding — content covers the nav.
          Positioned.fill(
            child: Column(
              children: [
                if (isOffline)
                  MaterialBanner(
                    content: const Text('No internet connection'),
                    leading: const Icon(Icons.wifi_off, color: Colors.white),
                    backgroundColor: Colors.red.shade700,
                    contentTextStyle: const TextStyle(color: Colors.white),
                    actions: const [SizedBox.shrink()],
                  ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: isReadingMode ? 0 : navTotalHeight,
                    ),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Extracted bottom nav widget — clean, no labels, Flipboard style.
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: kBottomNavHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.crop_square_rounded,
                activeIcon: Icons.square_rounded,
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: Icons.grid_view_outlined,
                activeIcon: Icons.grid_view_rounded,
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                icon: Icons.search_rounded,
                activeIcon: Icons.search_rounded,
                isActive: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: Icons.notifications_outlined,
                activeIcon: Icons.notifications_rounded,
                isActive: currentIndex == 3,
                onTap: () => onTap(3),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                activeIcon: Icons.person_rounded,
                isActive: currentIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        height: 56,
        child: Icon(
          isActive ? activeIcon : icon,
          size: 24,
          color: isActive ? Colors.white : const Color(0xFF6B6B6B),
        ),
      ),
    );
  }
}
