import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// หน้า "ลืมรหัสผ่าน" — ตั้งรหัสผ่านใหม่ (UI เท่านั้น ยังไม่ผูก API)
class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  void _onSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ยืนยันรหัสผ่านใหม่ — ยังไม่ได้เชื่อมต่อระบบ'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // แถบหัวเรื่อง + ปุ่มย้อนกลับ
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Material(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Get.back(),
                            child: const SizedBox(
                              width: 40,
                              height: 40,
                              child: Icon(Icons.arrow_back, size: 20),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'ลืมรหัสผ่าน',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // ไอคอน
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withValues(alpha: 0.25),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.shield_outlined,
                        color: colorScheme.onPrimary,
                        size: 34,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // หัวข้อ
                  Text(
                    'ตั้งรหัสผ่านใหม่',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'โปรดตั้งรหัสผ่านใหม่เพื่อรักษาความปลอดภัยบัญชี MyPaws ของคุณ',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 26),

                  // รหัสผ่านใหม่
                  const _FieldLabel('รหัสผ่านใหม่'),
                  const SizedBox(height: 7),
                  TextField(
                    obscureText: _obscureNew,
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration(
                      context,
                      hintText: 'กรอกรหัสผ่านใหม่',
                      obscure: _obscureNew,
                      onToggleObscure: () {
                        setState(() => _obscureNew = !_obscureNew);
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ยืนยันรหัสผ่านใหม่
                  const _FieldLabel('ยืนยันรหัสผ่านใหม่'),
                  const SizedBox(height: 7),
                  TextField(
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _onSubmit(),
                    decoration: _inputDecoration(
                      context,
                      hintText: 'ยืนยันรหัสผ่านใหม่',
                      obscure: _obscureConfirm,
                      onToggleObscure: () {
                        setState(() => _obscureConfirm = !_obscureConfirm);
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ปุ่มยืนยัน
                  SizedBox(
                    height: 50,
                    child: FilledButton(
                      onPressed: _onSubmit,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'ยืนยัน',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hintText,
    required bool obscure,
    required VoidCallback onToggleObscure,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontSize: 13,
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      isDense: true,
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      prefixIcon: Icon(
        Icons.lock_outline,
        size: 18,
        color: colorScheme.onSurfaceVariant,
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
      suffixIcon: IconButton(
        tooltip: obscure ? 'แสดงรหัสผ่าน' : 'ซ่อนรหัสผ่าน',
        onPressed: onToggleObscure,
        icon: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 18,
        ),
      ),
      suffixIconConstraints: const BoxConstraints(minWidth: 42, minHeight: 42),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: BorderSide(color: colorScheme.primary, width: 1.4),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
