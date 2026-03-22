import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/router/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/gradient_overlay.dart';
import '../../core/widgets/app_image.dart';
import '../../shared/providers/repository_providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardingData(
      image:
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=1200',
      title: 'Discover Lifestyle Stories',
      description:
          'Curated content on hotels, restaurants, fashion, wellness & travel — all in one beautiful app.',
    ),
    _OnboardingData(
      image:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1200',
      title: 'Swipe Through Stories',
      description:
          'Read bite-sized slides at your pace. Each story is a visual journey — swipe to explore.',
    ),
    _OnboardingData(
      image:
          'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=1200',
      title: 'Go Premium',
      description:
          'Unlock exclusive stories, filters, bookmarks & an ad-free experience with News Brahma Premium.',
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _nextPage() {
    if (_isLastPage) {
      _completeOnboarding();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _completeOnboarding() {
    ref.read(authRepositoryProvider).setOnboardingComplete();
    context.go(RouteNames.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    return Scaffold(
      body: Stack(
        children: [
          // Page view
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(
                    imageUrl: page.image,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  GradientOverlay.full(),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            page.title,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(color: Colors.white),
                          )
                              .animate(key: ValueKey('title-$index'))
                              .fadeIn(duration: 500.ms)
                              .slideX(begin: 0.1, end: 0),
                          const SizedBox(height: 12),
                          Text(
                            page.description,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  color:
                                      Colors.white.withValues(alpha: 0.85),
                                ),
                          )
                              .animate(
                                key: ValueKey('desc-$index'),
                                delay: 200.ms,
                              )
                              .fadeIn(duration: 500.ms)
                              .slideX(begin: 0.1, end: 0),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // Bottom controls
          Positioned(
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).padding.bottom + 32,
            child: Row(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: _pages.length,
                  effect: ExpandingDotsEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    activeDotColor: accent,
                    dotColor: Colors.white.withValues(alpha: 0.4),
                    expansionFactor: 3,
                  ),
                ),
                const Spacer(),
                if (!_isLastPage)
                  TextButton(
                    onPressed: _completeOnboarding,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7)),
                    ),
                  ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 48),
                    backgroundColor: accent,
                  ),
                  child: Text(_isLastPage ? 'Get Started' : 'Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String image;
  final String title;
  final String description;

  const _OnboardingData({
    required this.image,
    required this.title,
    required this.description,
  });
}
