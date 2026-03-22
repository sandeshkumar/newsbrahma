import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/router/route_names.dart';
import '../../core/extensions/date_extensions.dart';
import '../../core/extensions/num_extensions.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../data/models/story_model.dart';
import '../story_viewer/widgets/flipboard_page_view.dart';
import '../../shared/providers/home_reading_mode_provider.dart';
import 'home_provider.dart';
import 'widgets/home_shimmer.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;
  int _lastTabCount = 0;

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  TabController _getTabController(int tabCount) {
    if (tabCount != _lastTabCount) {
      final oldIndex = _tabController?.index ?? 0;
      _tabController?.removeListener(_onTabChanged);
      _tabController?.dispose();
      _lastTabCount = tabCount;
      _tabController = TabController(
        length: tabCount,
        vsync: this,
        initialIndex: oldIndex.clamp(0, tabCount - 1),
      );
      _tabController!.addListener(_onTabChanged);
    }
    return _tabController!;
  }

  void _onTabChanged() {
    final controller = _tabController;
    if (controller == null || controller.indexIsChanging) return;
    final state = ref.read(homeProvider);
    _currentPageIndex = 0;
    ref.read(homeReadingModeProvider.notifier).state = false;
    if (controller.index == 0) {
      ref.read(homeProvider.notifier).selectCategory(null);
    } else if (controller.index - 1 < state.categories.length) {
      final cat = state.categories[controller.index - 1];
      ref.read(homeProvider.notifier).selectCategory(cat.id);
    }
  }

  int _currentPageIndex = 0;
  int _resetCounter = 0;

  String? _categoryName(HomeState state, String categoryId) {
    final cat = state.categories.where((c) => c.id == categoryId);
    return cat.isNotEmpty ? cat.first.name : null;
  }

  void _openStory(BuildContext context, StoryModel story) {
    context.push('${RouteNames.story}/${story.id}');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    if (state.isLoading) {
      return Scaffold(
        appBar: AppBar(),
        body: const HomeShimmer(),
      );
    }

    final tabCount = 1 + state.categories.length;
    final tabController = _getTabController(tabCount);

    final displayStories = state.selectedCategoryId != null
        ? state.stories
            .where((s) => s.categoryId == state.selectedCategoryId)
            .toList()
        : state.stories;

    // Landing page (hero + 2 grid) only if >3 stories; otherwise all individual
    final storyCount = displayStories.length;
    final hasLanding = storyCount > 3;
    final individualStories = hasLanding
        ? displayStories.sublist(3)
        : displayStories;
    final totalPages = hasLanding
        ? 1 + individualStories.length
        : individualStories.length;

    // Determine current category name for bottom bar
    final barIdx = hasLanding ? _currentPageIndex - 1 : _currentPageIndex;
    final currentCategoryName = barIdx >= 0 &&
            barIdx < individualStories.length
        ? _categoryName(state, individualStories[barIdx].categoryId)
        : state.selectedCategoryId != null
            ? _categoryName(state, state.selectedCategoryId!)
            : 'FOR YOU';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Layer 1: Tab bar at the very top (always present, under flip content)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _FlipboardTabBar(
                controller: tabController,
                categories: state.categories.map((c) => c.name).toList(),
                accent: accent,
                isForYou: tabController.index == 0,
              ),
            ),
            // Layer 2: FlipboardPageView.
            // On page 0, offset below tab bar so tabs remain tappable.
            // On page 1+, fills entire area (covers tabs).
            Positioned(
              top: _currentPageIndex == 0
                  ? (tabController.index == 0 ? 44.0 : 80.0)
                  : 0,
              left: 0,
              right: 0,
              bottom: 0,
              child: totalPages > 0
                  ? FlipboardPageView(
                      key: ValueKey('${state.selectedCategoryId ?? '__all__'}_$_resetCounter'),
                      itemCount: totalPages,
                      onPageChanged: (index) {
                        setState(() => _currentPageIndex = index);
                        ref.read(homeReadingModeProvider.notifier).state =
                            index > 0;
                      },
                      itemBuilder: (context, pageIndex) {
                        if (hasLanding && pageIndex == 0) {
                          final heroStory = displayStories[0];
                          final gridStory1 = displayStories[1];
                          final gridStory2 = displayStories[2];
                          return _FeedPage(
                            heroStory: heroStory,
                            gridStory1: gridStory1,
                            gridStory2: gridStory2,
                            heroCatName:
                                _categoryName(state, heroStory.categoryId),
                            gridCatName1:
                                _categoryName(state, gridStory1.categoryId),
                            gridCatName2:
                                _categoryName(state, gridStory2.categoryId),
                            heroTimeAgo: heroStory.publishedAt?.timeAgo ?? '',
                            accent: accent,
                            isForYou: state.selectedCategoryId == null,
                            onHeroTap: () =>
                                _openStory(context, heroStory),
                            onGrid1Tap: () =>
                                _openStory(context, gridStory1),
                            onGrid2Tap: () =>
                                _openStory(context, gridStory2),
                          );
                        } else {
                          final idx = hasLanding ? pageIndex - 1 : pageIndex;
                          final story = individualStories[idx];
                          final catName =
                              _categoryName(state, story.categoryId);
                          return _SingleStoryPage(
                            story: story,
                            categoryName: catName,
                            timeAgo: story.publishedAt?.timeAgo ?? '',
                            accent: accent,
                            onTap: () => _openStory(context, story),
                          );
                        }
                      },
                    )
                  : const Center(child: Text('No stories')),
            ),
            // Layer 3: Bottom bar overlays at bottom when reading
            if (_currentPageIndex > 0)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _HomeBottomBar(
                  categoryName: currentCategoryName ?? 'NEWS',
                  accent: accent,
                  onClose: () {
                    setState(() {
                      _currentPageIndex = 0;
                      _resetCounter++;
                    });
                    ref.read(homeReadingModeProvider.notifier).state = false;
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Flipboard top nav — matches real Flipboard exactly:
///   Row 1: `FOR YOU  #HOTELS  #RESTAURANTS  ...  ≡` with thick red underline on selected
///   Row 2: `ALL STORIES  FEATURED  VIDEO` sub-tabs (only on category pages, not FOR YOU)
class _FlipboardTabBar extends StatelessWidget {
  final TabController controller;
  final List<String> categories;
  final Color accent;
  final bool isForYou;

  const _FlipboardTabBar({
    required this.controller,
    required this.categories,
    required this.accent,
    required this.isForYou,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ─── Row 1: Main category tabs ───
          SizedBox(
            height: 44,
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    controller: controller,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    // Thick red underline — same width as the text
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(color: accent, width: 3),
                    ),
                    indicatorSize: TabBarIndicatorSize.label,
                    dividerHeight: 0,
                    labelColor: Colors.black,
                    unselectedLabelColor: const Color(0xFF9CA3AF),
                    labelStyle: GoogleFonts.dmSans(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.3,
                    ),
                    unselectedLabelStyle: GoogleFonts.dmSans(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.only(left: 4),
                    tabs: [
                      const Tab(text: 'FOR YOU'),
                      ...categories
                          .map((c) => Tab(text: '#${c.toUpperCase()}')),
                    ],
                  ),
                ),
                // Hamburger menu
                GestureDetector(
                  onTap: () {},
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.only(left: 8, right: 14),
                    child: Icon(Icons.menu, size: 26, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
          // ─── Row 2: Sub-navigation (only for category pages) ───
          if (!isForYou) _buildSubNav(),
        ],
      ),
    );
  }

  Widget _buildSubNav() {
    return Container(
      height: 36,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 14),
        children: [
          _SubTab(label: 'ALL STORIES', isSelected: true),
          _SubTab(label: 'FEATURED', isSelected: false),
          _SubTab(label: 'VIDEO', isSelected: false),
        ],
      ),
    );
  }
}

class _SubTab extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _SubTab({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
            color: isSelected ? Colors.black : const Color(0xFFADB5BD),
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

/// Flipboard-style black bottom bar shown when reading stories (after first flip).
class _HomeBottomBar extends StatelessWidget {
  final String categoryName;
  final Color accent;
  final VoidCallback onClose;

  const _HomeBottomBar({
    required this.categoryName,
    required this.accent,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      color: Colors.black,
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            // Close button — returns to landing
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                onClose();
              },
              behavior: HitTestBehavior.opaque,
              child: const SizedBox(
                width: 56,
                height: 48,
                child: Icon(Icons.close, color: Colors.white, size: 22),
              ),
            ),
            // Category tag (center)
            Expanded(
              child: Center(
                child: Text(
                  '#${categoryName.toUpperCase()}',
                  style: GoogleFonts.dmSans(
                    color: accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            // More options
            GestureDetector(
              onTap: () {},
              behavior: HitTestBehavior.opaque,
              child: const SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.more_horiz, color: Colors.white, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One feed page: hero card (top ~55%) + 2-column grid (bottom ~45%).
/// Has top padding to sit below the tab bar (tabs are in a Stack layer behind).
class _FeedPage extends StatelessWidget {
  final StoryModel heroStory;
  final StoryModel? gridStory1;
  final StoryModel? gridStory2;
  final String? heroCatName;
  final String? gridCatName1;
  final String? gridCatName2;
  final String heroTimeAgo;
  final Color accent;
  final bool isForYou;
  final VoidCallback onHeroTap;
  final VoidCallback? onGrid1Tap;
  final VoidCallback? onGrid2Tap;

  const _FeedPage({
    required this.heroStory,
    this.gridStory1,
    this.gridStory2,
    this.heroCatName,
    this.gridCatName1,
    this.gridCatName2,
    required this.heroTimeAgo,
    required this.accent,
    this.isForYou = true,
    required this.onHeroTap,
    this.onGrid1Tap,
    this.onGrid2Tap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
                // Hero card — top portion
                Expanded(
                  flex: 60,
                  child: _HeroCard(
                    story: heroStory,
                    categoryName: heroCatName,
                    timeAgo: heroTimeAgo,
                    accent: accent,
                    onTap: onHeroTap,
                  ),
                ),
                // 2-column grid — bottom portion
                Expanded(
                  flex: 40,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (gridStory1 != null)
                          Expanded(
                            child: _GridCard(
                              story: gridStory1!,
                              categoryName: gridCatName1,
                              onTap: onGrid1Tap!,
                            ),
                          )
                        else
                          const Expanded(child: SizedBox.shrink()),
                        const SizedBox(width: 8),
                        if (gridStory2 != null)
                          Expanded(
                            child: _GridCard(
                              story: gridStory2!,
                              categoryName: gridCatName2,
                              onTap: onGrid2Tap!,
                            ),
                          )
                        else
                          const Expanded(child: SizedBox.shrink()),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

/// Single story page — matches story_viewer_screen article layout exactly.
class _SingleStoryPage extends StatelessWidget {
  final StoryModel story;
  final String? categoryName;
  final String timeAgo;
  final Color accent;
  final VoidCallback onTap;

  const _SingleStoryPage({
    required this.story,
    this.categoryName,
    required this.timeAgo,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Image area with category tag — 60%
            Expanded(
              flex: 60,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(imageUrl: story.coverImageUrl, fit: BoxFit.cover),
                  Positioned(
                    bottom: 12,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        '#${(categoryName ?? 'NEWS').toUpperCase()}',
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // White content area — 40%
            Expanded(
              flex: 40,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Headline
                    Text(
                      story.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.lora(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF111827),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Source line: category · time · reading time
                    Text(
                      'News Brahma  ·  $timeAgo  ·  ${story.readingTimeSec.readingTime}',
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        color: const Color(0xFF9CA3AF),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Body text from subtitle
                    Expanded(
                      child: Text(
                        story.subtitle ?? '',
                        overflow: TextOverflow.fade,
                        style: GoogleFonts.dmSans(
                          fontSize: 15,
                          color: const Color(0xFF374151),
                          height: 1.6,
                        ),
                      ),
                    ),
                    // Action row
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 22,
                            color: const Color(0xFF6B7280),
                          ),
                          if (story.likeCount > 0) ...[
                            const SizedBox(width: 5),
                            Text(
                              story.likeCount.compact,
                              style: GoogleFonts.dmSans(
                                fontSize: 13,
                                color: const Color(0xFF6B7280),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                          const SizedBox(width: 24),
                          const Icon(Icons.chat_bubble_outline,
                              size: 22, color: Color(0xFF6B7280)),
                          const SizedBox(width: 24),
                          const Icon(Icons.add,
                              size: 24, color: Color(0xFF6B7280)),
                          const Spacer(),
                          const Icon(Icons.ios_share,
                              size: 22, color: Color(0xFF6B7280)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Hero card: full-width image with headline + source at bottom.
class _HeroCard extends StatelessWidget {
  final StoryModel story;
  final String? categoryName;
  final String timeAgo;
  final Color accent;
  final VoidCallback onTap;

  const _HeroCard({
    required this.story,
    this.categoryName,
    required this.timeAgo,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImage(imageUrl: story.coverImageUrl, fit: BoxFit.cover),
          // Bottom gradient
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 180,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
          ),
          // Small black rectangle badge (Flipboard-style)
          Positioned(
            left: 16,
            bottom: 130,
            child: Container(
              width: 22,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Headline + source
          Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Large bold serif headline — matches Flipboard's massive text
                Text(
                  story.title,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lora(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.18,
                  ),
                ),
                const SizedBox(height: 8),
                // Source line: "News Brahma · 1h" + three-dot
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${categoryName ?? 'News Brahma'} · $timeAgo',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.more_vert,
                        size: 20,
                        color: Colors.white.withValues(alpha: 0.6)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Grid card: image top, headline below, source at bottom.
class _GridCard extends StatelessWidget {
  final StoryModel story;
  final String? categoryName;
  final VoidCallback onTap;

  const _GridCard({
    required this.story,
    this.categoryName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: AppImage(
                imageUrl: story.coverImageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Headline — bold, tight
          Text(
            story.title,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF111827),
              height: 1.25,
            ),
          ),
          const SizedBox(height: 5),
          // Source line: ⚡ Source · time + three-dot
          Row(
            children: [
              Icon(Icons.bolt, size: 13, color: Colors.amber.shade700),
              const SizedBox(width: 2),
              Expanded(
                child: Text(
                  '${categoryName ?? 'News Brahma'} · ${story.publishedAt?.timeAgo ?? ''}',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    color: const Color(0xFF9CA3AF),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.more_vert, size: 16, color: Color(0xFF9CA3AF)),
            ],
          ),
        ],
      ),
    );
  }
}
