import '../entities/user.dart';
import '../repositories/i_auth_repo.dart';

class ValidateInvitationCode {
  final IAuthRepo _repo;
  ValidateInvitationCode(this._repo);
  Future<bool> call(String code) => _repo.validateInvitationCode(code);
}

class SignInWithEmail {
  final IAuthRepo _repo;
  SignInWithEmail(this._repo);
  Future<User> call(String email, String password) => _repo.signInWithEmail(email, password);
}

class SavePin {
  final IAuthRepo _repo;
  SavePin(this._repo);
  Future<void> call(String pin) => _repo.savePin(pin);
}

class GetCurrentUser {
  final IAuthRepo _repo;
  GetCurrentUser(this._repo);
  Future<User?> call() => _repo.getCurrentUser();
}

class SignOut {
  final IAuthRepo _repo;
  SignOut(this._repo);
  Future<void> call() => _repo.signOut();
}