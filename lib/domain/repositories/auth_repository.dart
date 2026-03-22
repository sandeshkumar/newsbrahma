import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<void> sendOtp(String phoneNumber);
  Future<UserModel> verifyOtp(String phoneNumber, String otp);
  Future<UserModel> loginWithGoogle();
  Future<UserModel> loginWithApple();
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> loginAsGuest();
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingComplete();
}
