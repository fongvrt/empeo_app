import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/i_auth_repo.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../../../mock/mock_auth_repo.dart';

// ── 1. Data & Use Case Providers ─────────────────────────────────────────────
final authRepoProvider = Provider<IAuthRepo>(
  (ref) => MockAuthRepo(),
);

final validateInvitationCodeProvider = Provider(
  (ref) => ValidateInvitationCode(ref.read(authRepoProvider)),
);
final signInWithEmailProvider = Provider(
  (ref) => SignInWithEmail(ref.read(authRepoProvider)),
);
final savePinProvider = Provider(
  (ref) => SavePin(ref.read(authRepoProvider)),
);
final signOutProvider = Provider(
  (ref) => SignOut(ref.read(authRepoProvider)),
);

// ── 2. Auth Flow States ──────────────────────────────────────────────────────
enum AuthStep { invitation, signIn, pinSetup, authenticated }

class AuthState {
  final AuthStep step;
  final bool isLoading;
  final String? error;       
  final String? invitationCode;
  final User? currentUser;   

  const AuthState({
    this.step = AuthStep.invitation,
    this.isLoading = false,
    this.error,
    this.invitationCode,
    this.currentUser,
  });

  AuthState copyWith({
    AuthStep? step,
    bool? isLoading,
    String? error,      
    String? invitationCode,
    User? currentUser,
  }) {
    return AuthState(
      step: step ?? this.step,
      isLoading: isLoading ?? this.isLoading,
      error: error,     
      invitationCode: invitationCode ?? this.invitationCode,
      currentUser: currentUser ?? this.currentUser,
    );
  }
}

// ── 3. Auth Notifier ─────────────────────────────────────────────────────────
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<void> validateCode(String code) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final valid = await ref.read(validateInvitationCodeProvider).call(code);
      if (valid) {
        state = state.copyWith(
          isLoading: false,
          step: AuthStep.signIn,
          invitationCode: code,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Invitation code ไม่ถูกต้อง',
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await ref.read(signInWithEmailProvider).call(email, password);
      state = state.copyWith(
        isLoading: false,
        step: AuthStep.pinSetup,
        currentUser: user,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> savePin(String pin) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(savePinProvider).call(pin);
      state = state.copyWith(
        isLoading: false,
        step: AuthStep.authenticated,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> signOut() async {
    await ref.read(signOutProvider).call();
    state = const AuthState();
  }
}

// ── 4. Global Provider ────────────────────────────────────────────────────────
final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);