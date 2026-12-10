import 'package:flutter_application_1/features/auth/forgot_password/forgot_password_page.dart';
import 'package:flutter_application_1/features/auth/login/login_page.dart';
import 'package:flutter_application_1/features/auth/register/register_page.dart';
import 'package:flutter_application_1/features/profile/change_email/change_email_page.dart';
import 'package:flutter_application_1/features/profile/change_password/change_password_page.dart';
import 'package:flutter_application_1/features/profile/external_link/external_link_page.dart';
import 'package:material_ui/material_ui.dart';

/// ชื่อเส้นทาง (route) และตารางเส้นทางของทั้งแอป — รวมไว้ที่เดียว
abstract final class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String changeEmail = '/change-email';
  static const String changePassword = '/change-password';
  static const String externalLink = '/external-link';

  /// หน้าแรกของแอป
  static const String initial = login;

  /// ใช้กับ `MaterialApp(routes: ...)`
  static Map<String, WidgetBuilder> get routes => {
    login: (_) => const LoginPage(),
    register: (_) => const RegisterPage(),
    forgotPassword: (_) => const ForgotPasswordPage(),
    changeEmail: (_) => const ChangeEmailPage(),
    changePassword: (_) => const ChangePasswordPage(),
    externalLink: (_) => const ExternalLinkPage(),
  };
}
