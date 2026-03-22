import '../../data/models/story_model.dart';

abstract class SearchRepository {
  Future<List<StoryModel>> search(String query, {int limit = 20});
  Future<List<String>> getTrendingSearches();
  Future<List<String>> getRecentSearches();
  Future<void> saveRecentSearch(String query);
  Future<void> clearRecentSearches();
}
