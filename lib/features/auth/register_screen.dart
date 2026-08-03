import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../health_profile/health_profile_screen.dart';
import 'widgets/auth_form_fields.dart';
import '/service/auth_service.dart';
import '../../session.dart';




class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _username = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _username.dispose();
    super.dispose();
  }

  int get _passwordStrength {
    final len = _password.text.length;
    if (len == 0) return 0;
    if (len < 4) return 1;
    if (len < 8) return 2;
    return 3;
  }




// OLD REGISTER FUNCTION

/*  void _register() async {
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب الموافقة على الشروط أولاً')),
      );
      return;
    }
    // TODO: once the backend is live, replace this with:
    final response = await AuthService().register(
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      username: _firstName.text.trim() + _lastName.text.trim(),
      password: _password.text,
      confirmPassword: _confirmPassword.text,
    );
    if (response['status_code'] == 201) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const HealthProfileScreen()));
    }
  }
*/


//NEW REGISTER FUNCTION
void _register() async {
  if (!_agreedToTerms) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('يجب الموافقة على الشروط أولاً')),
    );
    return;
  }

  try {
    final response = await AuthService().register(
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      username: _firstName.text.trim() + _lastName.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      confirmPassword: _confirmPassword.text,
    );

    if (response['status_code'] == 201) {
      Session().loginAs(
        token: response['token']?.toString() ?? '',
        userId: response['user_id']?.toString() ?? '',
      );

      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response['message']?.toString() ?? 'فشل إنشاء الحساب')),
      );
    }
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تعذر إنشاء الحساب، تحقق من اتصالك')),
    );
  }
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
              _buildTopBar(),
              const SizedBox(height: 6),
              Text(
                'أنشئ حسابك',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'دقيقة واحدة، ثم يصبح كل تحذير مبنيًّا على حالتك.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 26),
              _buildNameRow(),
              const SizedBox(height: 15),
              buildAuthLabel('البريد الإلكتروني'),
              buildAuthTextField(
                controller: _email,
                hint: 'hamed@example.com',
                keyboardType: TextInputType.emailAddress,
                icon: Icons.mail_outline_rounded,
              ),
              const SizedBox(height: 15),
              buildAuthLabel('كلمة المرور'),
              buildAuthPasswordField(
                controller: _password,
                obscure: _obscurePassword,
                onToggle: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 9),
              _buildStrengthMeter(),
              const SizedBox(height: 13),
              buildAuthLabel('تأكيد كلمة المرور'),
              buildAuthPasswordField(
                controller: _confirmPassword,
                obscure: _obscureConfirm,
                onToggle: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
              ),
              const SizedBox(height: 17),
              _buildTermsCheckbox(),
              const SizedBox(height: 22),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.ink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'إنشاء الحساب',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.inkSoft,
                      ),
                      children: [
                        const TextSpan(text: 'لديك حساب بالفعل؟ '),
                        TextSpan(
                          text: 'سجّل الدخول',
                          style: TextStyle(
                            color: AppColors.tealDeep,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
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

  Widget _buildNameRow() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildAuthLabel('الاسم الأول'),
              buildAuthTextField(controller: _firstName, hint: 'حامد'),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildAuthLabel('الاسم الأخير'),
              buildAuthTextField(
                controller: _lastName,
                hint: 'اكتب اسم العائلة',
              ),
            ],
          ),
        ),
      ],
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
              fontSize: 12,
              height: 1.85,
              color: AppColors.inkSoft,
            ),
          ),
        ),
      ],
    );
  }
}
