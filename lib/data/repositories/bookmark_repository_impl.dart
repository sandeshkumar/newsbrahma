import '../../domain/repositories/bookmark_repository.dart';
import '../../data/models/bookmark_model.dart';

class MockBookmarkRepository implements BookmarkRepository {
  final List<BookmarkModel> _bookmarks = [];
  int _nextId = 1;

  @override
  Future<List<BookmarkModel>> getBookmarks(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _bookmarks.where((b) => b.userId == userId).toList();
  }

  @override
  Future<List<BookmarkModel>> getBookmarksByCollection(
      String userId, String collectionName) async {
    return _bookmarks
        .where((b) => b.userId == userId && b.collectionName == collectionName)
        .toList();
  }

  @override
  Future<List<String>> getCollections(String userId) async {
    final collections = _bookmarks
        .where((b) => b.userId == userId)
        .map((b) => b.collectionName)
        .toSet()
        .toList();
    if (!collections.contains('All')) collections.insert(0, 'All');
    return collections;
  }

  @override
  Future<void> addBookmark(String userId, String storyId,
      {String collectionName = 'All'}) async {
    _bookmarks.add(BookmarkModel(
      id: 'bookmark-${_nextId++}',
      userId: userId,
      storyId: storyId,
      collectionName: collectionName,
      createdAt: DateTime.now(),
    ));
  }

  @override
  Future<void> removeBookmark(String userId, String storyId) async {
    _bookmarks.removeWhere((b) => b.userId == userId && b.storyId == storyId);
  }

  @override
  Future<bool> isBookmarked(String userId, String storyId) async {
    return _bookmarks.any((b) => b.userId == userId && b.storyId == storyId);
  }

  @override
  Future<void> moveToCollection(String bookmarkId, String newCollectionName) async {
    final index = _bookmarks.indexWhere((b) => b.id == bookmarkId);
    if (index >= 0) {
      _bookmarks[index] = _bookmarks[index].copyWith(collectionName: newCollectionName);
    }
  }
}
