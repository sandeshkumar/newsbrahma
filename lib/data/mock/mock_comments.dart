import '../models/comment_model.dart';
import 'mock_images.dart';

class MockComments {
  MockComments._();

  static List<CommentModel> forStory(String storyId) {
    return _comments
        .where((c) => c.storyId == storyId)
        .toList()
      ..sort((a, b) =>
          (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));
  }

  static final _comments = <CommentModel>[
    CommentModel(
      id: 'comment-1',
      userId: 'user-2',
      storyId: 'story-1',
      content: 'Stayed here last month. Absolutely magical! The lake view rooms are worth every penny.',
      userName: 'Riya Kapoor',
      userAvatarUrl: MockImages.avatars[1],
      likeCount: 12,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    CommentModel(
      id: 'comment-2',
      userId: 'user-3',
      storyId: 'story-1',
      parentId: 'comment-1',
      content: 'Totally agree! The sunset dinner by the lake was unforgettable.',
      userName: 'Vikram Singh',
      userAvatarUrl: MockImages.avatars[2],
      likeCount: 5,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    CommentModel(
      id: 'comment-3',
      userId: 'user-4',
      storyId: 'story-1',
      content: 'What\'s the best time to visit? Planning a trip for our anniversary.',
      userName: 'Ananya Patel',
      userAvatarUrl: MockImages.avatars[3],
      likeCount: 3,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    CommentModel(
      id: 'comment-4',
      userId: 'user-2',
      storyId: 'story-2',
      content: 'The Gol Gappa shots are incredible! Must try the tasting menu.',
      userName: 'Riya Kapoor',
      userAvatarUrl: MockImages.avatars[1],
      likeCount: 8,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    CommentModel(
      id: 'comment-5',
      userId: 'user-3',
      storyId: 'story-3',
      content: 'Sabyasachi never disappoints. The Bengal-inspired collection is breathtaking.',
      userName: 'Vikram Singh',
      userAvatarUrl: MockImages.avatars[2],
      likeCount: 15,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    CommentModel(
      id: 'comment-6',
      userId: 'user-4',
      storyId: 'story-5',
      content: 'Finally someone covers the hidden gems! Cola Beach is my favorite.',
      userName: 'Ananya Patel',
      userAvatarUrl: MockImages.avatars[3],
      likeCount: 9,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];
}
