import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../health_profile/health_profile_screen.dart';
import 'register_screen.dart';
import 'widgets/auth_form_fields.dart';
import '/service/auth_service.dart';
import '../../session.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }
//ORIGNAL LOGIN FUNCTION
 /* void _login()async
  {
    
     final response=await AuthService().login(_email.text, _password.text);
     int statusCode = response['status_code'];
    if(statusCode==200){
       Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
    );
    }
    // TODO:else send message for user
   
  }
  */

//NEW LOGIN FUNCTION
void _login() async {
  try {
    final response = await AuthService().login(_email.text.trim(), _password.text);
    final statusCode = response['status_code'];

    if (statusCode == 200) {
      // TODO (backend): confirm exact key names Django returns for the
      // auth token and user id, then fix these two lines to match.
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
        SnackBar(content: Text(response['message']?.toString() ?? 'فشل تسجيل الدخول')),
      );
    }
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تعذر تسجيل الدخول، تحقق من اتصالك')),
    );
  }
}


// OLD GUEST FUNCTION
  /* void _continueAsGuest() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
    );
  } */
 

 // NEW GUEST FUNCTION
 void _continueAsGuest() {
  Session().continueAsGuest();
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
  );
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
              const SizedBox(height: 40),
              Image.asset('assets/images/bayyinah_logo_icon.png', width: 88),
              const SizedBox(height: 20),
              Text('أهلاً بك في بيّنة', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text(
                'سجّل الدخول لحفظ ملفك الصحي وسجلّ فحوصاتك.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 30),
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
                onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
              const SizedBox(height: 14),
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.tealDeep),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.ink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('تسجيل الدخول',
                      style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 24),
              buildAuthDivider(),
              const SizedBox(height: 20),
              SizedBox(
                height: 54,
                child: OutlinedButton.icon(
                  onPressed: _continueAsGuest,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: AppColors.ink, width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  icon: const Icon(Icons.public_rounded, size: 18, color: AppColors.ink),
                  label: const Text('المتابعة كضيف',
                      style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.ink)),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  ),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: AppColors.inkSoft),
                      children: [
                        const TextSpan(text: 'ليس لديك حساب؟ '),
                        TextSpan(
                          text: 'أنشئ حساباً',
                          style: TextStyle(color: AppColors.tealDeep, fontWeight: FontWeight.w600),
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
}