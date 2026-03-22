import '../../data/models/bookmark_model.dart';

abstract class BookmarkRepository {
  Future<List<BookmarkModel>> getBookmarks(String userId);
  Future<List<BookmarkModel>> getBookmarksByCollection(
      String userId, String collectionName);
  Future<List<String>> getCollections(String userId);
  Future<void> addBookmark(String userId, String storyId,
      {String collectionName = 'All'});
  Future<void> removeBookmark(String userId, String storyId);
  Future<bool> isBookmarked(String userId, String storyId);
  Future<void> moveToCollection(
      String bookmarkId, String newCollectionName);
}
