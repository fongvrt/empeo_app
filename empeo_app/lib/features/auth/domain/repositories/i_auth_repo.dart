import '../entities/user.dart';

abstract class IAuthRepo {
  Future<bool> validateInvitationCode(String code);
  Future<User> signInWithEmail(String email, String password);
  Future<void> savePin(String pin);
  Future<String?> getSavedPin();
  Future<User?> getCurrentUser();
  Future<void> signOut();
}