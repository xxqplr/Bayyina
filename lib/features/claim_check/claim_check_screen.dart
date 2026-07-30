import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'verifying_screen.dart';
import '../menu/app_drawer.dart';
import '../history/history_screen.dart';
import '../settings/settings_screen.dart';



enum _InputMethod { text, link, image }

class ClaimCheckScreen extends StatefulWidget {
  const ClaimCheckScreen({super.key});

  @override
  
  State<ClaimCheckScreen> createState() => _ClaimCheckScreenState();
}

final _scaffoldKey = GlobalKey<ScaffoldState>();
class _ClaimCheckScreenState extends State<ClaimCheckScreen> {
  _InputMethod _method = _InputMethod.text;
  final _claimController = TextEditingController(
    text:
        'مغلي القرفة مع العسل على الريق يعالج السكري نهائياً ويغنيك عن الأنسولين، جرّبه شهر وشوف النتيجة…',
  );
  final int _bottomTab = 0;

  @override
  void dispose() {
    _claimController.dispose();
    super.dispose();
  }

  void _verify() {
    if (_claimController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب الادعاء أولاً')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VerifyingScreen(claimText: _claimController.text),
      ),
    );
  }

  void _tabTapped(int i) {
  if (i == 0) return; // already on this screen
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => i == 1 ? const HistoryScreen() : const SettingsScreen(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Text('ما الذي تريد\nالتحقق منه؟',
                        style: Theme.of(context).textTheme.headlineLarge),
                    const SizedBox(height: 22),
                    _buildMethodSelector(),
                    const SizedBox(height: 18),
                    _buildInputArea(),
                    const SizedBox(height: 16),
                    _buildVerifyButton(),
                    const SizedBox(height: 24),
                    _buildRecentChecks(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildBottomTabBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
      child: Row(
        children: [
                IconButton(
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        icon: const Icon(Icons.menu_rounded, color: AppColors.ink),
      ),
                const Spacer(),
          Image.asset('assets/images/bayyinah_logo_icon.png', width: 30),
          const SizedBox(width: 8),
          const Text('بيّنة',
              style: TextStyle(
                  fontFamily: 'Readex Pro',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink)),
          const Spacer(),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFEBE7DC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person_outline, size: 20, color: AppColors.ink),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodSelector() {
    Widget tab(_InputMethod method, IconData icon, String label) {
      final selected = _method == method;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _method = method),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 44,
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: AppColors.ink.withValues(alpha: 0.08),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 16,
                    color: selected ? AppColors.ink : const Color(0xFF8B8677)),
                const SizedBox(width: 6),
                Text(label,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: selected ? AppColors.ink : const Color(0xFF8B8677),
                    )),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFEBE7DC),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          tab(_InputMethod.text, Icons.notes_rounded, 'نص'),
          tab(_InputMethod.link, Icons.link_rounded, 'رابط'),
          tab(_InputMethod.image, Icons.image_outlined, 'صورة'),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    if (_method != _InputMethod.text) {
      return Container(
        height: 196,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.line, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          _method == _InputMethod.link
              ? 'ألصق رابط المنشور هنا — قريبًا'
              : 'أرفق صورة المنشور هنا — قريبًا',
          style: TextStyle(color: Colors.grey.shade500, fontSize: 13.5),
        ),
      );
    }

    return Container(
      constraints: const BoxConstraints(minHeight: 196),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _claimController,
            onChanged: (_) => setState(() {}),
            maxLength: 1000,
            maxLines: 6,
            minLines: 4,
            style: const TextStyle(fontSize: 15, height: 1.7, color: AppColors.ink),
            decoration: const InputDecoration(
              border: InputBorder.none,
              counterText: '',
              isCollapsed: true,
            ),
          ),
          const Divider(color: Color(0xFFEFEBE0), height: 26),
          Row(
            children: [
              _squareIconButton(Icons.content_paste_rounded),
              const SizedBox(width: 9),
              _squareIconButton(Icons.upload_rounded),
              const Spacer(),
              Text(
                '${_claimController.text.length} / ١٠٠٠ حرف',
                style: const TextStyle(fontSize: 11.5, color: Color(0xFF9A9484)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _squareIconButton(IconData icon) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.tealMist,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 16, color: AppColors.tealDeep),
    );
  }

  Widget _buildVerifyButton() {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: _verify,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: const Icon(Icons.search, size: 18),
        label: const Text('تحقّق الآن',
            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildRecentChecks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('آخر فحوصاتك',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink)),
            Text('عرض الكل',
                style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.tealDeep)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.falseColor,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('زيت الحبة السوداء يعالج الضغط',
                        style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ink)),
                    const SizedBox(height: 4),
                    Text('ادعاء كاذب · أمس',
                        style: TextStyle(fontSize: 11.5, color: Colors.grey.shade500)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomTabBar() {
    Widget item(int index, IconData icon, String label) {
      final active = _bottomTab == index;
      return Expanded(
        child: InkWell(
          onTap: () => _tabTapped(index),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 22, color: active ? AppColors.ink : Colors.grey.shade400),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? AppColors.ink : Colors.grey.shade400,
                  )),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          item(0, Icons.search_rounded, 'فحص'),
          item(1, Icons.receipt_long_rounded, 'السجل'),
          item(2, Icons.person_outline_rounded, 'حسابي'),
        ],
      ),
    );
  }
}