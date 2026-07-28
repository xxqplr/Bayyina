import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return; // guard: screen might be gone already
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 46),
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(
                'assets/images/bayyinah_logo_full.png',
                width: 264,
              ),
              const Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.only(bottom: 22),
                child: Text(
                  'تحقّق قبل أن تُصدّق',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: 0.3,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: Container(
                  height: 3,
                  color: const Color(0xFFE4E0D3),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerRight,
                    widthFactor: 0.62,
                    child: Container(color: AppColors.teal),
                  ),
                ),
              ),
              const SizedBox(height: 66),
            ],
          ),
        ),
      ),
    );
  }
}