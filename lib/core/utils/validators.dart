/// ตัวตรวจสอบความถูกต้องของฟิลด์ต่าง ๆ (คืน `null` = ผ่าน)
abstract final class Validators {
  static final _emailRegExp = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
  static final _digitRegExp = RegExp(r'[0-9]');
  static final _letterRegExp = RegExp(r'[A-Za-zก-๙]');
  static final _specialRegExp = RegExp(r'[!@#%^&*(),.?":{}|<>_\-+=]');

  /// ฟิลด์ที่ห้ามว่าง
  static String? required(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  /// อีเมล
  static String? email(String? value) {
    final email = value?.trim() ?? '';
    final empty = required(email, 'กรุณากรอกอีเมล');
    if (empty != null) {
      return empty;
    }
    if (!_emailRegExp.hasMatch(email)) {
      return 'รูปแบบอีเมลไม่ถูกต้อง';
    }
    return null;
  }

  /// รหัสผ่าน: อย่างน้อย 8 ตัวอักษร มีตัวเลข ตัวอักษร และอักขระพิเศษ
  static String? password(String? value, {String label = 'รหัสผ่าน'}) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'กรุณากรอก$label';
    }
    if (password.length < 8) {
      return '$labelต้องมีความยาวอย่างน้อย 8 ตัวอักษร';
    }
    if (!_digitRegExp.hasMatch(password)) {
      return 'ต้องมีตัวเลขอย่างน้อย 1 ตัว';
    }
    if (!_letterRegExp.hasMatch(password)) {
      return 'ต้องมีตัวอักษรอย่างน้อย 1 ตัว';
    }
    if (!_specialRegExp.hasMatch(password)) {
      return 'ต้องมีอักขระพิเศษอย่างน้อย 1 ตัว (!@#%)';
    }
    return null;
  }

  /// รหัสผ่านใหม่ต้องไม่ซ้ำของเดิม
  static String? newPassword(String? value, String currentPassword) {
    final result = password(value, label: 'รหัสผ่านใหม่');
    if (result != null) {
      return result;
    }
    if (value == currentPassword) {
      return 'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสผ่านปัจจุบัน';
    }
    return null;
  }

  /// ยืนยันรหัสผ่านให้ตรงกับต้นฉบับ
  static String? confirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) {
      return 'กรุณายืนยันรหัสผ่านใหม่';
    }
    if (value != original) {
      return 'รหัสผ่านไม่ตรงกัน';
    }
    return null;
  }

  /// URL ภายนอก (ต้องเป็น http/https)
  static String? url(String? value) {
    final url = value?.trim() ?? '';
    if (url.isEmpty) {
      return 'กรุณากรอก URL';
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      return 'รูปแบบ URL ไม่ถูกต้อง (เช่น https://example.com)';
    }
    if (uri.scheme != 'http' && uri.scheme != 'https') {
      return 'URL ต้องขึ้นต้นด้วย http:// หรือ https://';
    }
    return null;
  }

  /// ชื่อเรื่อง (ยาวไม่เกิน 60 ตัวอักษร)
  static String? title(String? value, {int maxLength = 60}) {
    final title = value?.trim() ?? '';
    if (title.isEmpty) {
      return 'กรุณากรอกชื่อเรื่อง';
    }
    if (title.length > maxLength) {
      return 'ชื่อเรื่องยาวเกินไป (ไม่เกิน $maxLength ตัวอักษร)';
    }
    return null;
  }
}
