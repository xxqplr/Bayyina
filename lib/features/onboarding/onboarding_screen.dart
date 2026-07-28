import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class _OnboardData {
  final String step;
  final String title;
  final String body;
  final IconData icon;
  final Color background;

  const _OnboardData({
    required this.step,
    required this.title,
    required this.body,
    required this.icon,
    required this.background,
  });
}

const _pages = [
  _OnboardData(
    step: 'الخطوة الأولى',
    title: 'ألصق المنشور\nالذي يقلقك',
    body:
        'انسخ أي رسالة أو منشور طبي وصلك على واتساب أو فيسبوك، وألصقه في بيّنة كما هو.',
    icon: Icons.content_paste_rounded,
    background: AppColors.tealMist,
  ),
  _OnboardData(
    step: 'الخطوة الثانية',
    title: 'نطابقه بمراجع\nعلمية موثوقة',
    body:
        'يستخرج بيّنة الادعاء الطبي ويبحث عنه في قواعد بيانات معتمدة، لا في آراء عامة على الإنترنت.',
    icon: Icons.fact_check_rounded,
    background: Color(0xFFEAEFF1),
  ),
  _OnboardData(
    step: 'الخطوة الثالثة',
    title: 'ونحذّرك أنت\nلا شخصاً آخر',
    body:
        'أخبرنا بأمراضك المزمنة، فيصبح كل تحذير مبنيًّا على حالتك الصحية وأدويتك تحديدًا.',
    icon: Icons.health_and_safety_rounded,
    background: AppColors.falseMist,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  void _next() {
    if (_index == _pages.length - 1) {
      // Last slide — for now just prove navigation works.
      // We'll point this at the real login screen once it exists.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('التالي: شاشة تسجيل الدخول')),
      );
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: TextButton(
                  onPressed: _next, // "skip" behaves like next for now
                  child: const Text('تخطّي'),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final page = _pages[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 34),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 210,
                          decoration: BoxDecoration(
                            color: page.background,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          alignment: Alignment.center,
                          child: Icon(page.icon,
                              size: 72, color: AppColors.ink),
                        ),
                        const SizedBox(height: 38),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            page.step,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.4,
                              color: AppColors.tealDeep,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            page.title,
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            page.body,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(34, 0, 34, 44),
              child: Row(
                children: [
                  Row(
                    children: List.generate(
                      _pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(left: 7),
                        width: i == _index ? 22 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: i == _index
                              ? AppColors.teal
                              : const Color(0xFFCFCABB),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (_index == _pages.length - 1)
                    ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text('ابدأ الآن'),
                    )
                  else
                    InkWell(
                      onTap: _next,
                      borderRadius: BorderRadius.circular(29),
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: const BoxDecoration(
                          color: AppColors.ink,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back_rounded,
                            color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}