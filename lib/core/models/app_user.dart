/// ผู้ใช้ที่เข้าสู่ระบบแล้ว (โมเดลกลางของแอป)
class AppUser {
  const AppUser({required this.email, required this.displayName});

  final String email;
  final String displayName;
}
