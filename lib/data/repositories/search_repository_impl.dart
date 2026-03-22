import '../../domain/repositories/search_repository.dart';
import '../../data/models/story_model.dart';
import '../mock/mock_stories.dart';

class MockSearchRepository implements SearchRepository {
  final List<String> _recentSearches = [];

  @override
  Future<List<StoryModel>> search(String query, {int limit = 20}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final q = query.toLowerCase();
    return MockStories.all.where((s) {
      return s.title.toLowerCase().contains(q) ||
          (s.subtitle?.toLowerCase().contains(q) ?? false);
    }).take(limit).toList();
  }

  @override
  Future<List<String>> getTrendingSearches() async {
    return [
      'Luxury Hotels',
      'Street Food',
      'Fashion Week',
      'Wellness Retreat',
      'Goa Travel',
      'Fine Dining',
      'Yoga',
      'Sustainable Fashion',
    ];
  }

  @override
  Future<List<String>> getRecentSearches() async {
    return _recentSearches;
  }

  @override
  Future<void> saveRecentSearch(String query) async {
    _recentSearches.remove(query);
    _recentSearches.insert(0, query);
    if (_recentSearches.length > 10) {
      _recentSearches.removeLast();
    }
  }

  @override
  Future<void> clearRecentSearches() async {
    _recentSearches.clear();
  }
}
