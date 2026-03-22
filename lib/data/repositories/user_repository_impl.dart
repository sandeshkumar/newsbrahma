import '../../domain/repositories/user_repository.dart';
import '../../data/models/user_model.dart';
import '../mock/mock_users.dart';

class MockUserRepository implements UserRepository {
  @override
  Future<UserModel> getUserById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (id == MockUsers.currentUser.id) return MockUsers.currentUser;
    return MockUsers.journalists.firstWhere((u) => u.id == id,
        orElse: () => MockUsers.currentUser);
  }

  @override
  Future<UserModel> updateProfile(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return user;
  }

  @override
  Future<Map<String, int>> getReadingStats(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'storiesRead': 47,
      'minutesSpent': 320,
      'bookmarks': 12,
      'likes': 35,
    };
  }
}
