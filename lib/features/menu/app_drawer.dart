import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../history/history_screen.dart';
import '../settings/settings_screen.dart';



class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 314,
      backgroundColor: AppColors.inkDeep,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(32)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              _buildUserRow(),
              const SizedBox(height: 24),
              const Divider(color: Color(0xFF16394B), height: 1),
              const SizedBox(height: 8),
              _menuItem(
                icon: Icons.receipt_long_rounded,
                label: 'سجل الفحوصات',
                badge: '١٢',
                active: true,
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const HistoryScreen()),
                  );
                },
              ),
              _menuItem(
                icon: Icons.description_outlined,
                label: 'تفاصيل فحص سابق',
                onTap: () => _closeAndSnack(context, 'تفاصيل الفحص — قيد الإنشاء'),
              ),
              _menuItem(
                icon: Icons.person_outline_rounded,
                label: 'الملف الشخصي',
                onTap: () => _closeAndSnack(context, 'الملف الشخصي — قيد الإنشاء'),
              ),
              _menuItem(
                icon: Icons.settings_outlined,
                label: 'الإعدادات',
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                },
              ),
              const Spacer(),
              _buildShareCard(context),
              const SizedBox(height: 16),
              _buildLogoutRow(context),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserRow() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF16394B),
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: const Text('ح',
              style: TextStyle(
                  fontFamily: 'Readex Pro',
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5FD3C2))),
        ),
        const SizedBox(width: 13),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('حامد',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
            SizedBox(height: 4),
            Text('السكري · ضغط الدم',
                style: TextStyle(fontSize: 11.5, color: Color(0xFF6E8898))),
          ],
        ),
      ],
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    String? badge,
    bool active = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF123A50) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: active ? const Color(0xFF5FD3C2) : const Color(0xFF7E97A5)),
            const SizedBox(width: 14),
            Text(label,
                style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: active ? Colors.white : const Color(0xFFC6D8E0))),
            const Spacer(),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(badge,
                    style: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildShareCard(BuildContext context) {
    return InkWell(
      onTap: () => _closeAndSnack(context, 'مشاركة بيّنة — قيد الإنشاء'),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF123A50),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('شارك بيّنة',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
            const SizedBox(height: 6),
            Text('أرسله لمن يعتمد على وصفات واتساب.',
                style: TextStyle(fontSize: 11.5, height: 1.85, color: Colors.blue.shade100.withValues(alpha: 0.7))),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutRow(BuildContext context) {
    return InkWell(
      onTap: () => _closeAndSnack(context, 'تسجيل الخروج — قيد الإنشاء'),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: const [
            Icon(Icons.logout_rounded, size: 19, color: AppColors.falseColor),
            SizedBox(width: 13),
            Text('تسجيل الخروج',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFFD98374))),
          ],
        ),
      ),
    );
  }

  void _closeAndSnack(BuildContext context, String message) {
    Navigator.of(context).pop(); // close the drawer
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}