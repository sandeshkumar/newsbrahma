import '../../data/models/story_model.dart';
import '../../data/models/slide_model.dart';

abstract class StoryRepository {
  Future<List<StoryModel>> getFeed({String? cursor, int limit = 20});
  Future<List<StoryModel>> getFeaturedStories();
  Future<List<StoryModel>> getTrendingStories({int limit = 5});
  Future<List<StoryModel>> getStoriesByCategory(String categoryId,
      {String? cursor, int limit = 20});
  Future<StoryModel> getStoryBySlug(String slug);
  Future<StoryModel> getStoryById(String id);
  Future<List<SlideModel>> getSlides(String storyId);
  Future<void> incrementViewCount(String storyId);
  Future<void> toggleLike(String storyId, String userId);
  Future<bool> isLiked(String storyId, String userId);
}
