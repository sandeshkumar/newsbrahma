import '../../domain/repositories/story_repository.dart';
import '../../data/models/story_model.dart';
import '../../data/models/slide_model.dart';
import '../mock/mock_stories.dart';
import '../mock/mock_slides.dart';

class MockStoryRepository implements StoryRepository {
  final Set<String> _likedStories = {};

  @override
  Future<List<StoryModel>> getFeed({String? cursor, int limit = 20}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final allStories = MockStories.all;
    int startIndex = 0;
    if (cursor != null) {
      final idx = allStories.indexWhere((s) => s.id == cursor);
      if (idx >= 0) startIndex = idx + 1;
    }
    final endIndex = (startIndex + limit).clamp(0, allStories.length);
    return allStories.sublist(startIndex, endIndex);
  }

  @override
  Future<List<StoryModel>> getFeaturedStories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockStories.featured;
  }

  @override
  Future<List<StoryModel>> getTrendingStories({int limit = 5}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockStories.trending();
  }

  @override
  Future<List<StoryModel>> getStoriesByCategory(String categoryId,
      {String? cursor, int limit = 20}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return MockStories.byCategory(categoryId);
  }

  @override
  Future<StoryModel> getStoryBySlug(String slug) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockStories.all.firstWhere((s) => s.slug == slug);
  }

  @override
  Future<StoryModel> getStoryById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockStories.all.firstWhere((s) => s.id == id);
  }

  @override
  Future<List<SlideModel>> getSlides(String storyId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return MockSlides.forStory(storyId);
  }

  @override
  Future<void> incrementViewCount(String storyId) async {
    // No-op for mock
  }

  @override
  Future<void> toggleLike(String storyId, String userId) async {
    if (_likedStories.contains(storyId)) {
      _likedStories.remove(storyId);
    } else {
      _likedStories.add(storyId);
    }
  }

  @override
  Future<bool> isLiked(String storyId, String userId) async {
    return _likedStories.contains(storyId);
  }
}
