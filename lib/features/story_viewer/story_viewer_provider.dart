import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/story_model.dart';
import '../../data/models/slide_model.dart';
import '../../shared/providers/repository_providers.dart';

class StoryViewerState {
  final StoryModel? story;
  final List<SlideModel> slides;
  final int currentSlideIndex;
  final bool isLoading;
  final bool isLiked;
  final bool isBookmarked;
  final String? categoryName;
  final String? error;

  const StoryViewerState({
    this.story,
    this.slides = const [],
    this.currentSlideIndex = 0,
    this.isLoading = true,
    this.isLiked = false,
    this.isBookmarked = false,
    this.categoryName,
    this.error,
  });

  StoryViewerState copyWith({
    StoryModel? story,
    List<SlideModel>? slides,
    int? currentSlideIndex,
    bool? isLoading,
    bool? isLiked,
    bool? isBookmarked,
    String? categoryName,
    String? error,
  }) {
    return StoryViewerState(
      story: story ?? this.story,
      slides: slides ?? this.slides,
      currentSlideIndex: currentSlideIndex ?? this.currentSlideIndex,
      isLoading: isLoading ?? this.isLoading,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      categoryName: categoryName ?? this.categoryName,
      error: error,
    );
  }
}

class StoryViewerNotifier extends StateNotifier<StoryViewerState> {
  final Ref _ref;
  final String storyId;

  StoryViewerNotifier(this._ref, this.storyId)
      : super(const StoryViewerState()) {
    _loadStory();
  }

  Future<void> _loadStory() async {
    try {
      final storyRepo = _ref.read(storyRepositoryProvider);
      final categoryRepo = _ref.read(categoryRepositoryProvider);

      final results = await Future.wait([
        storyRepo.getStoryById(storyId),
        storyRepo.getSlides(storyId),
      ]);

      final story = results[0] as StoryModel;
      final slides = results[1] as List<SlideModel>;

      storyRepo.incrementViewCount(storyId);

      // Resolve category name
      String? catName;
      try {
        final category = await categoryRepo.getCategoryById(story.categoryId);
        catName = category.name;
      } catch (_) {
        catName = story.categoryId;
      }

      state = state.copyWith(
        story: story,
        slides: slides,
        categoryName: catName,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void setSlideIndex(int index) {
    state = state.copyWith(currentSlideIndex: index);
  }

  Future<void> toggleLike() async {
    final newLiked = !state.isLiked;
    state = state.copyWith(isLiked: newLiked);
    await _ref
        .read(storyRepositoryProvider)
        .toggleLike(storyId, 'user-1');
  }

  Future<void> toggleBookmark() async {
    final newBookmarked = !state.isBookmarked;
    state = state.copyWith(isBookmarked: newBookmarked);
    final bookmarkRepo = _ref.read(bookmarkRepositoryProvider);
    if (newBookmarked) {
      await bookmarkRepo.addBookmark('user-1', storyId);
    } else {
      await bookmarkRepo.removeBookmark('user-1', storyId);
    }
  }
}

final storyViewerProvider = StateNotifierProvider.autoDispose
    .family<StoryViewerNotifier, StoryViewerState, String>((ref, storyId) {
  return StoryViewerNotifier(ref, storyId);
});
