import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum VerdictType { trueVerdict, partiallyTrue, misleading, falseVerdict, notEnoughEvidence }

class ReferenceItem {
  final String badge; // "PM", "WHO", "Cochrane"...
  final String title;
  final String source;
  const ReferenceItem({required this.badge, required this.title, required this.source});
}

class VerdictData {
  final VerdictType type;
  final int confidencePercent;
  final int referenceCount;
  final String riskLabel; // "مرتفع", "متوسط", "منخفض"...
  final int riskBarsFilled; // out of 4
  final String? warningTitle;
  final String? warningBody;
  final String claimText;
  final String scienceExplanation;
  final List<String> bulletPoints;
  final List<ReferenceItem> references;

  const VerdictData({
    required this.type,
    required this.confidencePercent,
    required this.referenceCount,
    required this.riskLabel,
    required this.riskBarsFilled,
    this.warningTitle,
    this.warningBody,
    required this.claimText,
    required this.scienceExplanation,
    required this.bulletPoints,
    required this.references,
  });

  // Visual identity per verdict — everything the UI needs to style itself,
  // in one place, so the widgets below never hardcode a color by verdict.
  String get stampLabel => switch (type) {
        VerdictType.trueVerdict => 'موثّق',
        VerdictType.partiallyTrue => 'صحيح جزئياً',
        VerdictType.misleading => 'مضلل',
        VerdictType.falseVerdict => 'ادعاء كاذب',
        VerdictType.notEnoughEvidence => 'أدلة غير كافية',
      };

  String get stampLabelEn => switch (type) {
        VerdictType.trueVerdict => 'VERIFIED',
        VerdictType.partiallyTrue => 'PARTIALLY TRUE',
        VerdictType.misleading => 'MISLEADING',
        VerdictType.falseVerdict => 'FALSE CLAIM',
        VerdictType.notEnoughEvidence => 'NOT ENOUGH EVIDENCE',
      };

  Color get color => switch (type) {
        VerdictType.trueVerdict => AppColors.tealDeep,
        VerdictType.partiallyTrue => AppColors.misleadColor,
        VerdictType.misleading => AppColors.misleadColor,
        VerdictType.falseVerdict => AppColors.falseColor,
        VerdictType.notEnoughEvidence => AppColors.noneColor,
      };

  Color get mist => switch (type) {
        VerdictType.trueVerdict => AppColors.tealMist,
        VerdictType.partiallyTrue => AppColors.misleadMist,
        VerdictType.misleading => AppColors.misleadMist,
        VerdictType.falseVerdict => AppColors.falseMist,
        VerdictType.notEnoughEvidence => AppColors.noneMist,
      };

  IconData get stampIcon => switch (type) {
        VerdictType.trueVerdict => Icons.check_circle_outline_rounded,
        VerdictType.partiallyTrue => Icons.warning_amber_rounded,
        VerdictType.misleading => Icons.warning_amber_rounded,
        VerdictType.falseVerdict => Icons.close_rounded,
        VerdictType.notEnoughEvidence => Icons.help_outline_rounded,
      };
}

/// Sample matching the exact demo claim used in the claim-input and
/// verifying screens. Once claim_verification/data exists, this whole
/// object comes from your FastAPI response instead.
final sampleFalseVerdict = VerdictData(
  type: VerdictType.falseVerdict,
  confidencePercent: 94,
  referenceCount: 4,
  riskLabel: 'مرتفع',
  riskBarsFilled: 3,
  warningTitle: 'لا توقف الأنسولين أو أي دواء موصوف',
  warningBody:
      'أنت مسجّل لدينا بـ السكري من النوع الثاني وارتفاع ضغط الدم. '
      'إيقاف العلاج اعتمادًا على وصفة عشبية قد يؤدي إلى ارتفاع حاد في سكر الدم خلال أيام. '
      'كما أن العسل يرفع السكر مباشرة.',
  claimText:
      '«مغلي القرفة مع العسل على الريق يعالج السكري نهائياً ويغنيك عن الأنسولين»',
  scienceExplanation:
      'لا يوجد أي دليل علمي على أن القرفة تُغني عن أدوية السكري. أظهرت مراجعة منهجية '
      'شملت عشر تجارب سريرية أن أثر القرفة على سكر الدم ضعيف وغير ثابت، ولا يقترب من '
      'فعالية الأنسولين أو الميتفورمين. أما العسل فهو سكر بسيط يرفع الجلوكوز في الدم عند تناوله.',
  bulletPoints: const [
    'كلمة «يعالج نهائياً» لا تصف أي علاج للسكري من النوع الثاني.',
    'لم تُذكر أي جرعة أو مصدر في المنشور الأصلي.',
  ],
  references: const [
    ReferenceItem(
      badge: 'PM',
      title: 'Cinnamon for type 2 diabetes mellitus',
      source: 'Cochrane Review · ٢٠٢٣ · مراجعة منهجية',
    ),
    ReferenceItem(
      badge: 'WHO',
      title: 'إرشادات إدارة السكري من النوع الثاني',
      source: 'منظمة الصحة العالمية · ٢٠٢٤',
    ),
    ReferenceItem(
      badge: 'PM',
      title: 'Honey and glycemic response in diabetic patients',
      source: 'PubMed · ٢٠٢٢ · تجربة سريرية',
    ),
  ],
);

final sampleTrueVerdict = VerdictData(
  type: VerdictType.trueVerdict,
  confidencePercent: 91,
  referenceCount: 3,
  riskLabel: 'منخفض',
  riskBarsFilled: 1,
  claimText: '«شرب الماء الكافي يوميًا يساعد على تنظيم ضغط الدم»',
  scienceExplanation:
      'هذا الادعاء يتوافق مع الأدلة العلمية المتاحة. الجفاف المزمن يرتبط بارتفاع طفيف في '
      'ضغط الدم عبر تأثيره على حجم الدم ولزوجته، وشرب كمية كافية من الماء يدعم الوظائف '
      'الكلوية والدورة الدموية بشكل عام.',
  bulletPoints: const [
    'لا يوجد تعارض مع حالتك الصحية المسجّلة.',
    'هذا لا يغني عن أدوية ضغط الدم الموصوفة لك.',
  ],
  references: const [
    ReferenceItem(
      badge: 'WHO',
      title: 'إرشادات الترطيب والصحة القلبية الوعائية',
      source: 'منظمة الصحة العالمية · ٢٠٢٣',
    ),
    ReferenceItem(
      badge: 'PM',
      title: 'Hydration status and blood pressure regulation',
      source: 'PubMed · ٢٠٢٢ · مراجعة',
    ),
  ],
);

final sampleMisleadingVerdict = VerdictData(
  type: VerdictType.misleading,
  confidencePercent: 78,
  referenceCount: 5,
  riskLabel: 'متوسط',
  riskBarsFilled: 2,
  warningTitle: 'لا تستبدل دواءك بمكمّل غذائي',
  warningBody:
      'أنت مسجّل لدينا بـ ارتفاع ضغط الدم. الزنك قد يدعم مناعة عامة لكنه ليس بديلاً '
      'عن علاجك الحالي، والمبالغة في جرعاته قد تتعارض مع أدوية أخرى تتناولها.',
  claimText: '«الزنك يقوّي المناعة بنسبة ٩٠٪ ويمنع نزلات البرد نهائياً»',
  scienceExplanation:
      'للزنك دور مدعوم علميًا في تقصير مدة نزلات البرد عند تناوله خلال أول ٢٤ ساعة من '
      'الأعراض، لكن رقم «٩٠٪» ووصف «يمنع نهائياً» لا يستندان إلى أي دراسة منشورة، وهما '
      'مبالغة تسويقية أُضيفت لادعاء له أصل علمي محدود.',
  bulletPoints: const [
    'النسبة المذكورة (٩٠٪) غير موجودة في أي مصدر علمي.',
    'التأثير الموثّق هو تقصير مدة المرض، وليس الوقاية الكاملة منه.',
  ],
  references: const [
    ReferenceItem(
      badge: 'Cochrane',
      title: 'Zinc for the common cold',
      source: 'Cochrane Review · ٢٠٢١ · مراجعة منهجية',
    ),
  ],
);

final sampleNotEnoughEvidenceVerdict = VerdictData(
  type: VerdictType.notEnoughEvidence,
  confidencePercent: 41,
  referenceCount: 1,
  riskLabel: 'غير محدد',
  riskBarsFilled: 2,
  claimText: '«خل التفاح قبل النوم يساعد على حرق دهون البطن»',
  scienceExplanation:
      'الدراسات المتوفرة حول خل التفاح وحرق الدهون الموضعي محدودة العدد وصغيرة الحجم، '
      'ولا توجد بيانات كافية لتأكيد أو نفي هذا الادعاء بثقة. عدم وجود دليل كافٍ لا يعني '
      'أن الادعاء صحيح.',
  bulletPoints: const [
    'لا توجد تجارب سريرية كبيرة وموثوقة حول هذا الادعاء تحديدًا.',
    '«حرق دهون موضعي» مفهوم غير مدعوم علميًا بشكل عام.',
  ],
  references: const [
    ReferenceItem(
      badge: 'PM',
      title: 'Apple cider vinegar and body weight — a small pilot study',
      source: 'PubMed · ٢٠١٨ · دراسة استطلاعية صغيرة',
    ),
  ],
);