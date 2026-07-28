import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'verdict_data.dart';

class ResultScreen extends StatelessWidget {
  final VerdictData verdict;
  const ResultScreen({super.key, required this.verdict});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    _buildStamp(),
                    const SizedBox(height: 16),
                    Text(
                      'درجة ثقة النظام: ${verdict.confidencePercent}٪ · بناءً على ${verdict.referenceCount} مراجع',
                      style: const TextStyle(fontSize: 12.5, color: AppColors.inkSoft),
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildRiskCard(),
                          if (verdict.warningTitle != null) ...[
                            const SizedBox(height: 14),
                            _buildWarningCard(context),
                          ],
                          const SizedBox(height: 20),
                          _sectionLabel('الادعاء الذي فحصناه'),
                          const SizedBox(height: 10),
                          _buildClaimBox(),
                          const SizedBox(height: 22),
                          _sectionLabel('ماذا يقول العلم'),
                          const SizedBox(height: 10),
                          Text(verdict.scienceExplanation,
                              style: const TextStyle(
                                  fontSize: 14, height: 1.9, color: AppColors.inkSoft)),
                          const SizedBox(height: 16),
                          ...verdict.bulletPoints.map(_buildBullet),
                          const SizedBox(height: 24),
                          _buildReferencesSection(),
                          const SizedBox(height: 22),
                          _buildDisclaimer(),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _buildActionBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_forward_rounded, color: AppColors.ink),
          ),
          const Expanded(
            child: Text('نتيجة التحقق',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink)),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share_outlined, color: AppColors.ink),
          ),
        ],
      ),
    );
  }

  Widget _buildStamp() {
    return SizedBox(
      width: 206,
      height: 206,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 176,
            height: 176,
            decoration: BoxDecoration(
              color: verdict.mist,
              shape: BoxShape.circle,
              border: Border.all(color: verdict.color, width: 2.4),
            ),
          ),
          Container(
            width: 206,
            height: 206,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: verdict.color.withValues(alpha: 0.28), width: 1.4),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(verdict.stampIcon, size: 40, color: verdict.color),
              const SizedBox(height: 10),
              Text(verdict.stampLabel,
                  style: TextStyle(
                      fontFamily: 'Readex Pro',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: verdict.color)),
              const SizedBox(height: 6),
              Text(verdict.stampLabelEn,
                  style: TextStyle(
                      fontSize: 10.5,
                      letterSpacing: 2.4,
                      fontWeight: FontWeight.w600,
                      color: verdict.color.withValues(alpha: 0.7))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRiskCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('مستوى الخطورة عليك',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink)),
              Text(verdict.riskLabel,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: verdict.color)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(4, (i) {
              final filled = i < verdict.riskBarsFilled;
              return Expanded(
                child: Container(
                  height: 8,
                  margin: EdgeInsets.only(left: i == 3 ? 0 : 5),
                  decoration: BoxDecoration(
                    color: filled ? verdict.color : const Color(0xFFE7E3D8),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF9C87), size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('تحذير خاص بحالتك',
                        style: TextStyle(
                            fontSize: 10.5,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFF9C87))),
                    const SizedBox(height: 8),
                    Text(verdict.warningTitle!,
                        style: const TextStyle(
                            fontFamily: 'Readex Pro',
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.5)),
                    const SizedBox(height: 10),
                    Text(verdict.warningBody ?? '',
                        style: const TextStyle(fontSize: 13, height: 2, color: Color(0xFFB9CEDA))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFF1E4B62), height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              const Expanded(
                child: Text('استشر طبيبك قبل أي تغيير',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF8FAAB9))),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                    color: AppColors.teal, borderRadius: BorderRadius.circular(10)),
                child: const Text('تواصل مع طبيب',
                    style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(text,
        style: const TextStyle(
            fontSize: 11.5,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
            color: AppColors.tealDeep));
  }

  Widget _buildClaimBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: const Border(right: BorderSide(color: AppColors.line, width: 3)),
      ),
      child: Text(verdict.claimText,
          style: const TextStyle(fontSize: 13.5, height: 2, color: AppColors.inkSoft)),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(color: verdict.color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: const TextStyle(fontSize: 13.5, height: 1.95, color: AppColors.inkSoft)),
          ),
        ],
      ),
    );
  }

  Widget _buildReferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _sectionLabel('المراجع المعتمدة'),
            Text('${verdict.referenceCount} مراجع',
                style: const TextStyle(
                    fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.tealDeep)),
          ],
        ),
        const SizedBox(height: 12),
        ...verdict.references.map(_buildReferenceCard),
        if (verdict.referenceCount > verdict.references.length)
          Container(
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.line, width: 1.5),
            ),
            child: Text('عرض المرجع ${verdict.references.length + 1}',
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.inkSoft)),
          ),
      ],
    );
  }

  Widget _buildReferenceCard(ReferenceItem ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: AppColors.tealMist, borderRadius: BorderRadius.circular(9)),
            child: Text(ref.badge,
                style: const TextStyle(
                    fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.tealDeep)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ref.title,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600, height: 1.7, color: AppColors.ink)),
                const SizedBox(height: 5),
                Text(ref.source,
                    style: TextStyle(fontSize: 11.5, color: Colors.grey.shade500)),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Icon(Icons.chevron_left_rounded, size: 18, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: BoxDecoration(color: const Color(0xFFEFEBE0), borderRadius: BorderRadius.circular(14)),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 17, color: Color(0xFF8B8677)),
          SizedBox(width: 11),
          Expanded(
            child: Text(
              'بيّنة أداة توعية تعتمد على مراجع علمية منشورة، ولا تُغني عن استشارة الطبيب أو الصيدلي.',
              style: TextStyle(fontSize: 12, height: 1.95, color: Color(0xFF7A7466)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(26, 16, 26, 30),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('مشاركة النتيجة — قيد الإنشاء')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(Icons.ios_share_rounded, size: 17),
                label: const Text('أرسل النتيجة',
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 54,
            height: 54,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.paper,
                side: const BorderSide(color: AppColors.line),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Icon(Icons.bookmark_border_rounded, color: AppColors.ink, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}