import '../../domain/repositories/comment_repository.dart';
import '../../data/models/comment_model.dart';
import '../mock/mock_comments.dart';

class MockCommentRepository implements CommentRepository {
  late final List<CommentModel> _comments = List.from(MockComments.forStory('story-1'))
    ..addAll(MockComments.forStory('story-2'))
    ..addAll(MockComments.forStory('story-3'))
    ..addAll(MockComments.forStory('story-5'));
  int _nextId = 100;

  @override
  Future<List<CommentModel>> getComments(String storyId,
      {String? cursor, int limit = 15}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _comments.where((c) => c.storyId == storyId).toList();
  }

  @override
  Future<CommentModel> addComment(
      String storyId, String userId, String content,
      {String? parentId}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final comment = CommentModel(
      id: 'comment-${_nextId++}',
      userId: userId,
      storyId: storyId,
      parentId: parentId,
      content: content,
      userName: 'You',
      createdAt: DateTime.now(),
    );
    _comments.insert(0, comment);
    return comment;
  }

  @override
  Future<void> deleteComment(String commentId) async {
    _comments.removeWhere((c) => c.id == commentId);
  }

  @override
  Future<void> reportComment(String commentId) async {
    // No-op for mock
  }

  @override
  Future<void> toggleLikeComment(String commentId) async {
    // No-op for mock
  }
}
