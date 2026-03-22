import '../../data/models/comment_model.dart';

abstract class CommentRepository {
  Future<List<CommentModel>> getComments(String storyId,
      {String? cursor, int limit = 15});
  Future<CommentModel> addComment(
      String storyId, String userId, String content,
      {String? parentId});
  Future<void> deleteComment(String commentId);
  Future<void> reportComment(String commentId);
  Future<void> toggleLikeComment(String commentId);
}
