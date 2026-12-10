import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// หน้าเปลี่ยนรหัสผ่าน — มี validation (ยังไม่ผูก API)
class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  static final _digitRegExp = RegExp(r'[0-9]');
  static final _letterRegExp = RegExp(r'[A-Za-zก-๙]');
  static final _specialRegExp = RegExp(r'[!@#%^&*(),.?":{}|<>_\-+=]');

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateCurrent(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'กรุณากรอกรหัสผ่านปัจจุบัน';
    }
    return null;
  }

  String? _validateNew(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'กรุณากรอกรหัสผ่านใหม่';
    }
    if (password.length < 8) {
      return 'รหัสผ่านต้องมีความยาวอย่างน้อย 8 ตัวอักษร';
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
    if (password == _currentController.text) {
      return 'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสผ่านปัจจุบัน';
    }
    return null;
  }

  String? _validateConfirm(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'กรุณายืนยันรหัสผ่านใหม่';
    }
    if (password != _newController.text) {
      return 'รหัสผ่านไม่ตรงกัน';
    }
    return null;
  }

  Future<void> _onSubmit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('เปลี่ยนรหัสผ่านเรียบร้อย'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      body: SafeArea(
        child: Column(
          children: [
            // แถบหัวเรื่อง + ปุ่มย้อนกลับ
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Stack(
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
                    'เปลี่ยนรหัสผ่าน',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // เนื้อหา
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'เปลี่ยนรหัสผ่าน',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'รหัสผ่านของคุณต้องมีความยาวอย่างน้อย 8 ตัวอักษร '
                          'และประกอบด้วยตัวเลข ตัวอักษร และอักขระพิเศษ (!@#%)',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // รหัสผ่านปัจจุบัน
                        const _FieldLabel('รหัสผ่านปัจจุบัน'),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _currentController,
                          obscureText: _obscureCurrent,
                          textInputAction: TextInputAction.next,
                          validator: _validateCurrent,
                          decoration: _inputDecoration(
                            context,
                            hintText: 'รหัสผ่านปัจจุบัน',
                            obscure: _obscureCurrent,
                            onToggleObscure: () {
                              setState(
                                () => _obscureCurrent = !_obscureCurrent,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),

                        // รหัสผ่านใหม่
                        const _FieldLabel('รหัสผ่านใหม่'),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _newController,
                          obscureText: _obscureNew,
                          textInputAction: TextInputAction.next,
                          validator: _validateNew,
                          onChanged: (_) {
                            // อัปเดตสถานะช่อง "ยืนยัน" ด้วยเมื่อรหัสใหม่เปลี่ยน
                            if (_formKey.currentState != null) {
                              setState(() {});
                            }
                          },
                          decoration: _inputDecoration(
                            context,
                            hintText: 'รหัสผ่านใหม่',
                            obscure: _obscureNew,
                            onToggleObscure: () {
                              setState(() => _obscureNew = !_obscureNew);
                            },
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ยืนยันรหัสผ่านใหม่
                        const _FieldLabel('ยืนยันรหัสผ่านใหม่'),
                        const SizedBox(height: 7),
                        TextFormField(
                          controller: _confirmController,
                          obscureText: _obscureConfirm,
                          textInputAction: TextInputAction.done,
                          validator: _validateConfirm,
                          onFieldSubmitted: (_) => _onSubmit(),
                          decoration: _inputDecoration(
                            context,
                            hintText: 'ยืนยันรหัสผ่านใหม่',
                            obscure: _obscureConfirm,
                            onToggleObscure: () {
                              setState(
                                () => _obscureConfirm = !_obscureConfirm,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ปุ่มติดขอบล่างจอ
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _isSubmitting ? null : _onSubmit,
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2.4),
                        )
                      : const Text(
                          'เปลี่ยนรหัสผ่าน',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
          ],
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

    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(9),
      borderSide: BorderSide(color: color, width: width),
    );

    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        fontSize: 13,
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      errorStyle: const TextStyle(fontSize: 11.5, height: 1.3),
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
      enabledBorder: border(colorScheme.outlineVariant, 1),
      focusedBorder: border(colorScheme.primary, 1.4),
      errorBorder: border(colorScheme.error, 1.2),
      focusedErrorBorder: border(colorScheme.error, 1.6),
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
