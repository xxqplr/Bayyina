import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../result/result_screen.dart';
import '../result/verdict_data.dart';

class VerifyingScreen extends StatefulWidget {
  final String claimText;
  const VerifyingScreen({super.key, required this.claimText});

  @override
  State<VerifyingScreen> createState() => _VerifyingScreenState();
}

class _VerifyingScreenState extends State<VerifyingScreen> {
  @override
  void initState() {
    super.initState();
    // Stand-in for the real backend round trip (embeddings + pgvector
    // search + LLM). Once claim_verification/data exists, this becomes
    // a real Dio call inside a Riverpod AsyncNotifier.
    Future.delayed(const Duration(milliseconds: 2600), () {
  if (!mounted) return;
  Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (_) => ResultScreen(verdict: sampleFalseVerdict)),
  );
});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDeep,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: Column(
                children: [
                  const SizedBox(height: 14),
                  _buildClaimBox(),
                  const SizedBox(height: 46),
                  _buildProgressRing(),
                  const SizedBox(height: 44),
                  _buildSteps(),
                ],
              ),
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.fromLTRB(34, 0, 34, 40),
              child: Text(
                'نراجع مصادر علمية حقيقية، لذلك قد يستغرق الأمر ثوانٍ قليلة.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.5, color: Color(0xFF5E7A8A), height: 1.9),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.close_rounded, color: Color(0xFFEAF3F1)),
          ),
          const Spacer(),
          const Text('جارٍ التحقق',
              style: TextStyle(
                  fontFamily: 'Readex Pro', fontSize: 15, color: Color(0xFFEAF3F1))),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildClaimBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF16394B),
        borderRadius: BorderRadius.circular(16),
        border: const Border(right: BorderSide(color: AppColors.teal, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('الادعاء قيد الفحص',
              style: TextStyle(
                  fontSize: 10.5,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5FD3C2))),
          const SizedBox(height: 8),
          Text(widget.claimText,
              style: const TextStyle(
                  fontSize: 13.5, height: 1.95, color: Color(0xFFC6D8E0))),
        ],
      ),
    );
  }

  Widget _buildProgressRing() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 0.65),
      duration: const Duration(milliseconds: 1800),
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return SizedBox(
          width: 162,
          height: 162,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 162,
                height: 162,
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 6,
                  backgroundColor: const Color(0xFF1B3B4C),
                  valueColor: const AlwaysStoppedAnimation(AppColors.teal),
                ),
              ),
              Container(
                width: 128,
                height: 128,
                decoration: const BoxDecoration(
                  color: AppColors.splashBackground,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/images/bayyinah_logo_icon.png',
                  width: 62,
                ),
              ),
              Positioned(
                bottom: -46,
                child: Text('${(value * 100).round()}٪',
                    style: const TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 34,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSteps() {
    return Column(
      children: [
        _step(
          done: true,
          title: 'استخراج الادعاء الطبي',
          subtitle: 'تم تحديد ادعاء واحد',
          showLine: true,
        ),
        _step(
          active: true,
          title: 'البحث في المراجع العلمية',
          subtitle: 'PubMed · منظمة الصحة العالمية',
          showLine: true,
        ),
        _step(title: 'مقارنة الادعاء بالأدلة', showLine: true),
        _step(title: 'مطابقة النتيجة بملفك الصحي', showLine: false),
      ],
    );
  }

  Widget _step({
    bool done = false,
    bool active = false,
    required String title,
    String? subtitle,
    required bool showLine,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              if (done)
                Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
                  child: const Icon(Icons.check, size: 14, color: AppColors.inkDeep),
                )
              else if (active)
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.teal, width: 2.4),
                  ),
                  child: Center(
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
                    ),
                  ),
                )
              else
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF1B3B4C), width: 2.4),
                  ),
                ),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 2,
                    color: done ? AppColors.teal : const Color(0xFF1B3B4C),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: (done || active)
                            ? const Color(0xFFEAF3F1)
                            : const Color(0xFF4E6D7E))),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(subtitle,
                      style: const TextStyle(fontSize: 11.5, color: Color(0xFF6E8898))),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}