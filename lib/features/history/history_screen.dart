import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../result/result_screen.dart';
import '../result/verdict_data.dart';

class _HistoryEntry {
  final String title;
  final String dateLabel;
  final VerdictData verdict;
  const _HistoryEntry({required this.title, required this.dateLabel, required this.verdict});
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = [
      _HistoryEntry(
        title: 'مغلي القرفة مع العسل يعالج السكري',
        dateLabel: 'اليوم',
        verdict: sampleFalseVerdict,
      ),
      _HistoryEntry(
        title: 'شرب الماء الكافي يوميًا ينظم ضغط الدم',
        dateLabel: 'أمس',
        verdict: sampleTrueVerdict,
      ),
      _HistoryEntry(
        title: 'الزنك يقوّي المناعة بنسبة ٩٠٪',
        dateLabel: 'قبل يومين',
        verdict: sampleMisleadingVerdict,
      ),
      _HistoryEntry(
        title: 'خل التفاح قبل النوم يحرق دهون البطن',
        dateLabel: 'الأسبوع الماضي',
        verdict: sampleNotEnoughEvidenceVerdict,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                itemCount: entries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) => _buildEntryCard(context, entries[i]),
              ),
            ),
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
            child: Text('سجل الفحوصات',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink)),
          ),
          const SizedBox(width: 40), // balances the back button so title stays centered
        ],
      ),
    );
  }

  Widget _buildEntryCard(BuildContext context, _HistoryEntry entry) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ResultScreen(verdict: entry.verdict)),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 42,
              decoration: BoxDecoration(
                color: entry.verdict.color,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.ink)),
                  const SizedBox(height: 4),
                  Text('${entry.verdict.stampLabel} · ${entry.dateLabel}',
                      style: TextStyle(fontSize: 11.5, color: Colors.grey.shade500)),
                ],
              ),
            ),
            Icon(Icons.chevron_left_rounded, size: 18, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}