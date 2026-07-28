import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../health_profile/health_profile_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;

  // Controllers hold whatever the user types. We dispose them when the
  // screen closes so they don't leak memory.
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _firstName.dispose();
    _lastName.dispose();
    super.dispose();
  }

  // Very simple heuristic just to drive the visual strength meter —
  // not real security logic, just UI feedback.
  int get _passwordStrength {
    final len = _password.text.length;
    if (len == 0) return 0;
    if (len < 4) return 1;
    if (len < 8) return 2;
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              if (!_isLogin) _buildBackAndLogoRow(),
              if (_isLogin) ...[
                const SizedBox(height: 20),
                Image.asset('assets/images/bayyinah_logo_icon.png',
                    width: 88),
                const SizedBox(height: 20),
              ],

              Text(
                _isLogin ? 'أهلاً بك في بيّنة' : 'أنشئ حسابك',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _isLogin
                    ? 'سجّل الدخول لحفظ ملفك الصحي وسجلّ فحوصاتك.'
                    : 'دقيقة واحدة، ثم يصبح كل تحذير مبنيًّا على حالتك.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 26),
              _buildSegmentedControl(),
              const SizedBox(height: 26),

              if (!_isLogin) _buildNameRow(),
              if (!_isLogin) const SizedBox(height: 15),

              _buildLabel('البريد الإلكتروني'),
              _buildTextField(
                controller: _email,
                hint: 'hamed@example.com',
                keyboardType: TextInputType.emailAddress,
                icon: Icons.mail_outline_rounded,
              ),
              const SizedBox(height: 15),

              _buildLabel('كلمة المرور'),
              _buildPasswordField(
                controller: _password,
                obscure: _obscurePassword,
                onToggle: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onChanged: (_) => setState(() {}),
              ),

              if (!_isLogin) ...[
                const SizedBox(height: 9),
                _buildStrengthMeter(),
              ],

              if (_isLogin) ...[
                const SizedBox(height: 14),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.tealDeep,
                    ),
                  ),
                ),
              ],

              if (!_isLogin) ...[
                const SizedBox(height: 13),
                _buildLabel('تأكيد كلمة المرور'),
                _buildPasswordField(
                  controller: _confirmPassword,
                  obscure: _obscureConfirm,
                  onToggle: () => setState(
                      () => _obscureConfirm = !_obscureConfirm),
                ),
                const SizedBox(height: 17),
                _buildTermsCheckbox(),
              ],

              const SizedBox(height: 22),
              _buildPrimaryButton(),

              if (_isLogin) ...[
                const SizedBox(height: 24),
                _buildDivider(),
                const SizedBox(height: 20),
                _buildGuestButton(),
              ],

              const SizedBox(height: 24),
              _buildFooterText(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackAndLogoRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () => setState(() => _isLogin = true),
            icon: const Icon(Icons.arrow_forward_rounded),
            color: AppColors.ink,
          ),
          const Spacer(),
          Image.asset('assets/images/bayyinah_logo_icon.png', width: 36),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFEBE7DC),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(child: _segmentTab('تسجيل الدخول', _isLogin)),
          Expanded(child: _segmentTab('حساب جديد', !_isLogin)),
        ],
      ),
    );
  }

  Widget _segmentTab(String label, bool selected) {
    return GestureDetector(
      onTap: () => setState(() => _isLogin = label == 'تسجيل الدخول'),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 44,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.ink.withValues(alpha: 0.07),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? AppColors.ink : const Color(0xFF8B8677),
          ),
        ),
      ),
    );
  }

  Widget _buildNameRow() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildLabel('الاسم الأول'),
              _buildTextField(controller: _firstName, hint: 'حامد'),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildLabel('الاسم الأخير'),
              _buildTextField(
                  controller: _lastName, hint: 'اكتب اسم العائلة'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    IconData? icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14.5, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon != null
            ? Icon(icon, size: 19, color: const Color(0xFF9A9484))
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.teal, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: onChanged,
      style: const TextStyle(
          fontSize: 15, color: AppColors.ink, letterSpacing: 2),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        suffixIcon: IconButton(
          icon: Icon(
            obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: 20,
            color: const Color(0xFF7E8A90),
          ),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.teal, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildStrengthMeter() {
    final strength = _passwordStrength;
    const labels = ['', 'ضعيفة', 'متوسطة', 'قوية'];
    return Row(
      children: [
        Expanded(
          child: Row(
            children: List.generate(4, (i) {
              final filled = i < strength;
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(left: i == 3 ? 0 : 4),
                  decoration: BoxDecoration(
                    color: filled ? AppColors.teal : const Color(0xFFE7E3D8),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
        ),
        if (strength > 0) ...[
          const SizedBox(width: 9),
          Text(
            labels[strength],
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.tealDeep,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _agreedToTerms = !_agreedToTerms),
          child: Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 1),
            decoration: BoxDecoration(
              color: _agreedToTerms ? AppColors.ink : Colors.white,
              border: Border.all(color: AppColors.line, width: 1.5),
              borderRadius: BorderRadius.circular(6),
            ),
            child: _agreedToTerms
                ? const Icon(Icons.check, size: 13, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'أوافق على شروط الاستخدام وسياسة الخصوصية',
            style: TextStyle(
                fontSize: 12, height: 1.85, color: AppColors.inkSoft),
          ),
        ),
      ],
    );
  }

  Widget _buildPrimaryButton() {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: () {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
  );
},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          _isLogin ? 'تسجيل الدخول' : 'إنشاء الحساب',
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.line)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text('أو',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
        ),
        const Expanded(child: Divider(color: AppColors.line)),
      ],
    );
  }

  Widget _buildGuestButton() {
    return SizedBox(
      height: 54,
      child: OutlinedButton.icon(
        onPressed: (){
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
  );
},
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: AppColors.ink, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: const Icon(Icons.public_rounded, size: 18, color: AppColors.ink),
        label: const Text(
          'المتابعة كضيف',
          style: TextStyle(
              fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.ink),
        ),
      ),
    );
  }

  Widget _buildFooterText() {
    if (_isLogin) {
      return Text(
        'بالمتابعة أنت توافق على شروط الاستخدام وسياسة الخصوصية',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 11.5, color: Colors.grey.shade500, height: 1.9),
      );
    }
    return Center(
      child: GestureDetector(
        onTap: () => setState(() => _isLogin = true),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 13, color: AppColors.inkSoft),
            children: [
              const TextSpan(text: 'لديك حساب بالفعل؟ '),
              TextSpan(
                text: 'سجّل الدخول',
                style: TextStyle(
                    color: AppColors.tealDeep, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}