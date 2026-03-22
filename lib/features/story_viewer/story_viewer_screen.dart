import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/extensions/date_extensions.dart';
import '../../core/extensions/num_extensions.dart';
import '../../data/models/slide_model.dart';
import 'story_viewer_provider.dart';
import 'widgets/flipboard_page_view.dart';

class StoryViewerScreen extends ConsumerStatefulWidget {
  final String storyId;
  const StoryViewerScreen({super.key, required this.storyId});

  @override
  ConsumerState<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends ConsumerState<StoryViewerScreen> {
  // Reading preferences
  double _fontSize = 15.0;
  bool _useSerif = false;
  bool _showReadingControls = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(storyViewerProvider(widget.storyId));
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    if (state.isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator(color: accent)),
      );
    }

    if (state.error != null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Error: ${state.error}')),
      );
    }

    final story = state.story!;
    final slides = state.slides;
    final categoryName = state.categoryName ?? story.categoryId;

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Column(
          children: [
            // Flipboard reading toolbar (shown/hidden)
            if (_showReadingControls)
              _ReadingToolbar(
                fontSize: _fontSize,
                useSerif: _useSerif,
                accent: accent,
                onFontSizeChanged: (size) =>
                    setState(() => _fontSize = size),
                onSerifToggled: () =>
                    setState(() => _useSerif = !_useSerif),
                onClose: () =>
                    setState(() => _showReadingControls = false),
              ),
            Expanded(
              child: FlipboardPageView(
                itemCount: slides.length,
                onPageChanged: (index) {
                  ref
                      .read(storyViewerProvider(widget.storyId).notifier)
                      .setSlideIndex(index);
                },
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return _SlidePage(
                    slide: slide,
                    isFirst: index == 0,
                    storyTitle: story.title,
                    storySubtitle: story.subtitle,
                    readingTime: story.readingTimeSec,
                    categoryName: categoryName,
                    likeCount: story.likeCount,
                    isLiked: state.isLiked,
                    accent: accent,
                    timeAgo: story.publishedAt?.timeAgo ?? '',
                    fontSize: _fontSize,
                    useSerif: _useSerif,
                    onLike: () => ref
                        .read(storyViewerProvider(widget.storyId).notifier)
                        .toggleLike(),
                    onShare: () =>
                        Share.share('${story.title}\n\nRead on News Brahma'),
                  );
                },
              ),
            ),
            _FlipboardBottomBar(
              categoryName: categoryName,
              accent: accent,
              onClose: () => Navigator.of(context).pop(),
              onTextFormat: () =>
                  setState(() => _showReadingControls = !_showReadingControls),
            ),
          ],
        ),
      ),
    );
  }
}

/// Flipboard reading toolbar — font size slider + serif/sans toggle
class _ReadingToolbar extends StatelessWidget {
  final double fontSize;
  final bool useSerif;
  final Color accent;
  final ValueChanged<double> onFontSizeChanged;
  final VoidCallback onSerifToggled;
  final VoidCallback onClose;

  const _ReadingToolbar({
    required this.fontSize,
    required this.useSerif,
    required this.accent,
    required this.onFontSizeChanged,
    required this.onSerifToggled,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      color: const Color(0xFF1A1A1A),
      padding: EdgeInsets.only(top: topPadding),
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            const SizedBox(width: 16),
            // Small A
            Text(
              'A',
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: Colors.white60,
                fontWeight: FontWeight.w500,
              ),
            ),
            // Font size slider
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: accent,
                  inactiveTrackColor: Colors.white24,
                  thumbColor: Colors.white,
                  thumbShape:
                      const RoundSliderThumbShape(enabledThumbRadius: 7),
                  trackHeight: 2,
                  overlayShape:
                      const RoundSliderOverlayShape(overlayRadius: 14),
                ),
                child: Slider(
                  value: fontSize,
                  min: 12,
                  max: 22,
                  onChanged: onFontSizeChanged,
                ),
              ),
            ),
            // Large A
            Text(
              'A',
              style: GoogleFonts.dmSans(
                fontSize: 22,
                color: Colors.white60,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 20),
            // Serif / Sans-serif toggle
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                onSerifToggled();
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: useSerif ? accent : Colors.white12,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  useSerif ? 'Serif' : 'Sans',
                  style: TextStyle(
                    fontFamily: useSerif ? 'Georgia' : null,
                    fontSize: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Close
            GestureDetector(
              onTap: onClose,
              behavior: HitTestBehavior.opaque,
              child: const SizedBox(
                width: 44,
                height: 52,
                child:
                    Icon(Icons.close, color: Colors.white60, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Flipboard article page — every slide shows headline + source + content.
class _SlidePage extends StatelessWidget {
  final SlideModel slide;
  final bool isFirst;
  final String storyTitle;
  final String? storySubtitle;
  final int readingTime;
  final String categoryName;
  final int likeCount;
  final bool isLiked;
  final Color accent;
  final String timeAgo;
  final double fontSize;
  final bool useSerif;
  final VoidCallback onLike;
  final VoidCallback onShare;

  const _SlidePage({
    required this.slide,
    required this.isFirst,
    required this.storyTitle,
    this.storySubtitle,
    required this.readingTime,
    required this.categoryName,
    required this.likeCount,
    required this.isLiked,
    required this.accent,
    required this.timeAgo,
    required this.fontSize,
    required this.useSerif,
    required this.onLike,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    final headlineStyle = useSerif
        ? GoogleFonts.lora(
            fontSize: fontSize + 7,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
            height: 1.2,
          )
        : GoogleFonts.dmSans(
            fontSize: fontSize + 6,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111827),
            height: 1.2,
          );

    final bodyStyle = useSerif
        ? GoogleFonts.lora(
            fontSize: fontSize,
            color: const Color(0xFF374151),
            height: 1.6,
          )
        : GoogleFonts.dmSans(
            fontSize: fontSize,
            color: const Color(0xFF374151),
            height: 1.6,
          );

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Image area with category tag
          Expanded(
            flex: 60,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(imageUrl: slide.imageUrl, fit: BoxFit.cover),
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
                      '#${categoryName.toUpperCase()}',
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

          // White content — headline always visible on every slide
          Expanded(
            flex: 40,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Headline
                  Text(
                    storyTitle,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: headlineStyle,
                  ),
                  const SizedBox(height: 8),
                  // Source line
                  Text(
                    'News Brahma  ·  $timeAgo  ·  ${readingTime.readingTime}',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      color: const Color(0xFF9CA3AF),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Body content
                  Expanded(
                    child: Text(
                      isFirst && storySubtitle != null
                          ? '$storySubtitle\n\n${slide.content}'
                          : slide.content,
                      overflow: TextOverflow.fade,
                      style: bodyStyle,
                    ),
                  ),
                  // Action row
                  _ActionRow(
                    likeCount: likeCount,
                    isLiked: isLiked,
                    accent: accent,
                    onLike: onLike,
                    onShare: onShare,
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Flipboard action icons row
class _ActionRow extends StatelessWidget {
  final int likeCount;
  final bool isLiked;
  final Color accent;
  final VoidCallback onLike;
  final VoidCallback onShare;

  const _ActionRow({
    required this.likeCount,
    required this.isLiked,
    required this.accent,
    required this.onLike,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    const iconColor = Color(0xFF6B7280);
    const iconSize = 22.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onLike();
            },
            child: Row(
              children: [
                Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  size: iconSize,
                  color: isLiked ? accent : iconColor,
                ),
                if (likeCount > 0) ...[
                  const SizedBox(width: 5),
                  Text(
                    likeCount.compact,
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      color: isLiked ? accent : iconColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 24),
          GestureDetector(
            onTap: () {},
            child: const Icon(
                Icons.chat_bubble_outline, size: iconSize, color: iconColor),
          ),
          const SizedBox(width: 24),
          GestureDetector(
            onTap: () {},
            child:
                const Icon(Icons.add, size: iconSize + 2, color: iconColor),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              onShare();
            },
            child: const Icon(
                Icons.ios_share, size: iconSize, color: iconColor),
          ),
        ],
      ),
    );
  }
}

/// Flipboard solid black bottom bar
class _FlipboardBottomBar extends StatelessWidget {
  final String categoryName;
  final Color accent;
  final VoidCallback onClose;
  final VoidCallback onTextFormat;

  const _FlipboardBottomBar({
    required this.categoryName,
    required this.accent,
    required this.onClose,
    required this.onTextFormat,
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
            // Close button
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
            // Text format button (Aa)
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                onTextFormat();
              },
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: Text(
                    'Aa',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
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
