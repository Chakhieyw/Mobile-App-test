import 'package:flutter_application_1/core/models/app_user.dart';

/// ผลลัพธ์จากการเรียกใช้บริการ (สำเร็จ/ไม่สำเร็จ + ข้อความ)
class AuthResult {
  const AuthResult.success(this.user)
    : isSuccess = true,
      message = null;

  const AuthResult.failure(this.message) : isSuccess = false, user = null;

  final bool isSuccess;
  final String? message;
  final AppUser? user;
}

/// บริการที่เกี่ยวกับบัญชีผู้ใช้ (ตอนนี้เป็น mock — ที่เดียวที่ต้องแก้เมื่อต่อ API จริง)
class AuthService {
  AuthService({this.latency = const Duration(milliseconds: 700)});

  /// ใช้ตัวเดียวทั้งแอป: `AuthService.instance.login(...)`
  static final AuthService instance = AuthService();

  final Duration latency;

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    // TODO: เปลี่ยนเป็นการเรียก API จริง
    if (password.toLowerCase().contains('wrong')) {
      return const AuthResult.failure('อีเมลหรือรหัสผ่านไม่ถูกต้อง');
    }
    return AuthResult.success(_userFromEmail(email));
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(latency);
    // TODO: เปลี่ยนเป็นการเรียก API จริง
    return AuthResult.success(
      AppUser(email: email, displayName: name.isEmpty ? 'MyPaws' : name),
    );
  }

  Future<AuthResult> resetPassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    await Future<void>.delayed(latency);
    // TODO: เปลี่ยนเป็นการเรียก API จริง
    if (newPassword != confirmPassword) {
      return const AuthResult.failure('รหัสผ่านไม่ตรงกัน');
    }
    return const AuthResult.success(null);
  }

  Future<AuthResult> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future<void>.delayed(latency);
    // TODO: เปลี่ยนเป็นการเรียก API จริง
    if (currentPassword == newPassword) {
      return const AuthResult.failure('รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสผ่านเดิม');
    }
    return const AuthResult.success(null);
  }

  Future<AuthResult> changeEmail({
    required String newEmail,
    String? currentPassword,
  }) async {
    await Future<void>.delayed(latency);
    // TODO: เปลี่ยนเป็นการเรียก API จริง
    return AuthResult.success(
      AppUser(email: newEmail, displayName: newEmail.split('@').first),
    );
  }

  Future<AuthResult> signInWithApple() => _socialSignIn('Apple');

  Future<AuthResult> signInWithGoogle() => _socialSignIn('Google');

  Future<AuthResult> _socialSignIn(String provider) async {
    await Future<void>.delayed(latency);
    // TODO: ต่อ SDK ของผู้ให้บริการจริง
    return AuthResult.failure(
      'ยังไม่ได้เชื่อมต่อการเข้าสู่ระบบด้วย $provider',
    );
  }

  AppUser _userFromEmail(String email) {
    final name = email.split('@').first;
    return AppUser(
      email: email,
      displayName: name.isEmpty ? 'MyPaws' : name,
    );
  }
}
