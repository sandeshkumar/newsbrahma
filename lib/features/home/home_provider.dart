import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/story_model.dart';
import '../../data/models/category_model.dart';
import '../../shared/providers/repository_providers.dart';

class HomeState {
  final List<StoryModel> stories;
  final List<StoryModel> featuredStories;
  final List<StoryModel> trendingStories;
  final List<CategoryModel> categories;
  final String? selectedCategoryId;
  final String? cursor;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final String? error;

  const HomeState({
    this.stories = const [],
    this.featuredStories = const [],
    this.trendingStories = const [],
    this.categories = const [],
    this.selectedCategoryId,
    this.cursor,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasReachedEnd = false,
    this.error,
  });

  HomeState copyWith({
    List<StoryModel>? stories,
    List<StoryModel>? featuredStories,
    List<StoryModel>? trendingStories,
    List<CategoryModel>? categories,
    String? selectedCategoryId,
    String? cursor,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasReachedEnd,
    String? error,
  }) {
    return HomeState(
      stories: stories ?? this.stories,
      featuredStories: featuredStories ?? this.featuredStories,
      trendingStories: trendingStories ?? this.trendingStories,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      cursor: cursor ?? this.cursor,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      error: error,
    );
  }
}

class HomeNotifier extends StateNotifier<HomeState> {
  final Ref _ref;

  HomeNotifier(this._ref) : super(const HomeState(isLoading: true)) {
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    try {
      final storyRepo = _ref.read(storyRepositoryProvider);
      final categoryRepo = _ref.read(categoryRepositoryProvider);

      final results = await Future.wait([
        storyRepo.getFeaturedStories(),
        storyRepo.getFeed(limit: 20),
        storyRepo.getTrendingStories(),
        categoryRepo.getCategories(),
      ]);

      final stories = results[1] as List<StoryModel>;

      state = state.copyWith(
        featuredStories: results[0] as List<StoryModel>,
        stories: stories,
        trendingStories: results[2] as List<StoryModel>,
        categories: results[3] as List<CategoryModel>,
        cursor: stories.isNotEmpty ? stories.last.id : null,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.hasReachedEnd) return;
    state = state.copyWith(isLoadingMore: true);

    try {
      final storyRepo = _ref.read(storyRepositoryProvider);
      final newStories =
          await storyRepo.getFeed(cursor: state.cursor, limit: 20);

      state = state.copyWith(
        stories: [...state.stories, ...newStories],
        cursor: newStories.isNotEmpty ? newStories.last.id : state.cursor,
        isLoadingMore: false,
        hasReachedEnd: newStories.isEmpty,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  Future<void> refresh() async {
    state = const HomeState(isLoading: true);
    await loadInitialData();
  }

  void selectCategory(String? categoryId) {
    state = state.copyWith(selectedCategoryId: categoryId);
  }
}

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier(ref);
});
