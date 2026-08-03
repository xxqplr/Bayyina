import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../claim_check/claim_check_screen.dart';
import '../../session.dart';
import '../../service/health_service.dart';

class _Condition {
  final String id;
  final String label;
  final IconData icon;
  const _Condition(this.id, this.label, this.icon);
}

// Stand-in for what your FastAPI backend will eventually return.
// Same shape (id + label), just hardcoded for now.
const _allConditions = [
  _Condition('diabetes', 'السكري', Icons.water_drop_outlined),
  _Condition('blood_pressure', 'ضغط الدم', Icons.favorite_border),
  _Condition('thyroid', 'الغدة الدرقية', Icons.local_fire_department_outlined),
  _Condition('asthma', 'الربو', Icons.air),
  _Condition('kidney', 'أمراض الكلى', Icons.waves_outlined),
  _Condition('heart', 'القلب والشرايين', Icons.monitor_heart_outlined),
  //_Condition('diabetes', 'السكري', Icons.water_drop_outlined),
  //_Condition('blood_pressure', 'ضغط الدم', Icons.favorite_border),
  _Condition('cholesterol', 'ارتفاع الكوليسترول', Icons.opacity_outlined),
  //_Condition('thyroid', 'الغدة الدرقية', Icons.local_fire_department_outlined),
  //_Condition('asthma', 'الربو', Icons.air),
  //_Condition('heart', 'القلب والشرايين', Icons.monitor_heart_outlined),
  //_Condition('kidney', 'أمراض الكلى', Icons.waves_outlined),
  _Condition('liver', 'أمراض الكبد', Icons.biotech_outlined),
  _Condition('anemia', 'فقر الدم', Icons.bloodtype_outlined),
  _Condition('epilepsy', 'الصرع', Icons.bolt_outlined),
  _Condition('osteoporosis', 'هشاشة العظام', Icons.accessibility_new_outlined),
  _Condition('allergies', 'الحساسية', Icons.grass_outlined),
  _Condition('cancer', 'السرطان', Icons.healing_outlined),
  _Condition('autoimmune', 'أمراض المناعة الذاتية', Icons.shield_outlined),
];

class HealthProfileScreen extends StatefulWidget {
  const HealthProfileScreen({super.key});

  @override
  State<HealthProfileScreen> createState() => _HealthProfileScreenState();
}

class _HealthProfileScreenState extends State<HealthProfileScreen> {
  bool _isLoading = true;
  final _searchController = TextEditingController();
  final Set<String> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    // Simulates the network delay of fetching the condition list from
    // your backend. Later, this becomes a real Dio call in a repository.
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _selectedIds.addAll(['diabetes', 'blood_pressure']); // demo defaults
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_Condition> get _filtered {
    final query = _searchController.text.trim();
    if (query.isEmpty) return _allConditions;
    return _allConditions.where((c) => c.label.contains(query)).toList();
  }

  String get _counterText {
    final n = _selectedIds.length;
    if (n == 0) return 'لم تختر شيئًا بعد';
    if (n == 1) return 'اخترت مرضًا واحدًا';
    if (n == 2) return 'اخترت مرضين';
    return 'اخترت $n أمراض';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            _buildProgressBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 22),
                    Text('ما الأمراض المزمنة\nالتي تتابعها؟',
                        style: Theme.of(context).textTheme.headlineLarge),
                    const SizedBox(height: 10),
                    Text(
                      _isLoading
                          ? 'جارٍ تحميل قائمة الأمراض…'
                          : 'اختر ما ينطبق عليك. سنستخدمها لتخصيص التحذيرات، ولن تُشارك مع أحد.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    _buildSearchField(),
                    const SizedBox(height: 20),
                    _isLoading ? _buildSkeletonGrid() : _buildConditionGrid(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_forward_rounded, color: AppColors.ink),
          ),
          const Expanded(
            child: Text(
              'ملفك الصحي',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ),
          TextButton(
            onPressed: _isLoading ? null : _goNext,
            child: const Text('تخطّي',
                style: TextStyle(color: AppColors.inkSoft, fontSize: 13.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      child: Row(
        children: [
          _bar(active: true),
          const SizedBox(width: 6),
          _bar(active: true),
          const SizedBox(width: 6),
          _bar(active: false),
        ],
      ),
    );
  }

  Widget _bar({required bool active}) {
    return Expanded(
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          color: active ? AppColors.teal : const Color(0xFFDCD8CC),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      style: const TextStyle(fontSize: 14, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: 'ابحث عن مرض…',
        hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF9A9484)),
        prefixIcon:
            const Icon(Icons.search, size: 20, color: Color(0xFF9A9484)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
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

  Widget _buildConditionGrid() {
    if (_filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Center(
          child: Text('لا توجد نتائج',
              style: TextStyle(color: Colors.grey.shade500)),
        ),
      );
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _filtered.map((c) => _buildConditionCard(c)).toList(),
    );
  }

  Widget _buildConditionCard(_Condition condition) {
    final selected = _selectedIds.contains(condition.id);
    final width = (MediaQuery.of(context).size.width - 26 * 2 - 10) / 2;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _selectedIds.remove(condition.id);
          } else {
            _selectedIds.add(condition.id);
          }
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: width,
        height: 92,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: selected ? null : Border.all(color: AppColors.line, width: 1.5),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  condition.icon,
                  size: 24,
                  color: selected ? const Color(0xFF5FD3C2) : AppColors.inkSoft,
                ),
                Text(
                  condition.label,
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: selected ? Colors.white : AppColors.ink,
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: 21,
                height: 21,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.teal : Colors.transparent,
                  border: selected
                      ? null
                      : Border.all(color: const Color(0xFFCFCABB), width: 1.6),
                ),
                child: selected
                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonGrid() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(6, (i) {
        final width = (MediaQuery.of(context).size.width - 26 * 2 - 10) / 2;
        return Container(
          width: width,
          height: 92,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE7E3D8), width: 1.5),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFFEBE7DC),
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              Container(
                width: 50 + (i % 3) * 15,
                height: 9,
                decoration: BoxDecoration(
                  color: const Color(0xFFEBE7DC),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(26, 16, 26, 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.paper.withValues(alpha: 0),
            AppColors.paper,
          ],
          stops: const [0.0, 0.3],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_counterText,
                  style: const TextStyle(fontSize: 13, color: AppColors.inkSoft)),
              GestureDetector(
                onTap: () => setState(() => _selectedIds.clear()),
                child: const Text(
                  'لا أعاني من أي منها',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.tealDeep,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _goNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                disabledBackgroundColor: const Color(0xFFE2DED1),
                foregroundColor: Colors.white,
                disabledForegroundColor: const Color(0xFFA8A292),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('التالي',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

 void _goNext() async {
  if (!Session().isGuest) {
    try {
      await HealthService().saveHealthProfile(_selectedIds.toList());
    } catch (e) {
      debugPrint('saveHealthProfile placeholder failed (expected until backend endpoint exists): $e');
    }
  }

  if (!mounted) return;
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const ClaimCheckScreen()),
  );
}
}