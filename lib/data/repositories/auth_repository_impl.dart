import '../../domain/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';
import '../mock/mock_users.dart';

class MockAuthRepository implements AuthRepository {
  UserModel? _currentUser;
  bool _hasOnboarded = false;

  @override
  Future<void> sendOtp(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<UserModel> verifyOtp(String phoneNumber, String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = MockUsers.currentUser;
    return _currentUser!;
  }

  @override
  Future<UserModel> loginWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = MockUsers.currentUser;
    return _currentUser!;
  }

  @override
  Future<UserModel> loginWithApple() async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = MockUsers.currentUser;
    return _currentUser!;
  }

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = MockUsers.currentUser;
    return _currentUser!;
  }

  @override
  Future<UserModel> loginAsGuest() async {
    _currentUser = MockUsers.guestUser;
    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<bool> isLoggedIn() async {
    return _currentUser != null;
  }

  @override
  Future<bool> hasCompletedOnboarding() async {
    return _hasOnboarded;
  }

  @override
  Future<void> setOnboardingComplete() async {
    _hasOnboarded = true;
  }
}
