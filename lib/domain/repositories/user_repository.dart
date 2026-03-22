import '../../data/models/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getUserById(String id);
  Future<UserModel> updateProfile(UserModel user);
  Future<Map<String, int>> getReadingStats(String userId);
}
