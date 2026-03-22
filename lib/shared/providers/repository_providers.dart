import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/story_repository.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../../domain/repositories/comment_repository.dart';
import '../../domain/repositories/search_repository.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/story_repository_impl.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../data/repositories/bookmark_repository_impl.dart';
import '../../data/repositories/comment_repository_impl.dart';
import '../../data/repositories/search_repository_impl.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});

final storyRepositoryProvider = Provider<StoryRepository>((ref) {
  return MockStoryRepository();
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return MockCategoryRepository();
});

final bookmarkRepositoryProvider = Provider<BookmarkRepository>((ref) {
  return MockBookmarkRepository();
});

final commentRepositoryProvider = Provider<CommentRepository>((ref) {
  return MockCommentRepository();
});

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return MockSearchRepository();
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return MockNotificationRepository();
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return MockUserRepository();
});
