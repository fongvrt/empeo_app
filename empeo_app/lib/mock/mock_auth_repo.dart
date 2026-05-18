import 'package:empeo_app/features/auth/domain/entities/user.dart';
import 'package:empeo_app/features/auth/domain/repositories/i_auth_repo.dart';

class MockAuthRepo implements IAuthRepo {
  String? _savedPin;
  User? _currentUser;

  static const _validCodes = ['EMPEO2025', 'DEMO123', 'TEST001'];

  // ── Mock Credentials ───────────────────────────────────────────────────────
  static const _mockEmail    = 'test@gmail.com';
  static const _mockPassword = 'test112233';

  @override
  Future<bool> validateInvitationCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _validCodes.contains(code.toUpperCase());
  }

  @override
  Future<User> signInWithEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (email != _mockEmail || password != _mockPassword) {
      throw Exception('อีเมลหรือรหัสผ่านไม่ถูกต้อง');
    }

    _currentUser = User(
      id: 'mock-user-001',
      email: email,
      displayName: 'Veeratorn',
      avatarUrl: null,
      companyCode: 'EMPEO2025',
    );
    print('========================================');
    print('ล็อกอินสำเร็จ! ชื่อผู้ใช้ในระบบคือ: ${_currentUser!.displayName}');
    print('========================================');
    return _currentUser!;
    
  }

  @override
  Future<void> savePin(String pin) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _savedPin = pin;
  }

  @override
  Future<String?> getSavedPin() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _savedPin;
  }

  @override
  Future<User?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _currentUser;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    _savedPin = null;
  }
}