import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../health_profile/health_profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Local-only for now — flip these to real state (SharedPreferences,
  // a settings provider, etc.) once you wire up persistence.
  bool _notificationsOn = true;
  bool _darkModeOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
                children: [
                  _buildProfileCard(),
                  const SizedBox(height: 22),
                  _sectionLabel('الحساب'),
                  const SizedBox(height: 10),
                  _buildGroup([
                    _settingsTile(
                      icon: Icons.favorite_border_rounded,
                      label: 'الملف الصحي',
                      trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const HealthProfileScreen()),
                      ),
                    ),
                    _settingsTile(
                      icon: Icons.lock_outline_rounded,
                      label: 'تغيير كلمة المرور',
                      trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
                      onTap: () => _stub(context, 'تغيير كلمة المرور'),
                    ),
                  ]),
                  const SizedBox(height: 22),
                  _sectionLabel('التطبيق'),
                  const SizedBox(height: 10),
                  _buildGroup([
                    _settingsTile(
                      icon: Icons.notifications_none_rounded,
                      label: 'الإشعارات',
                      trailing: Switch(
                        value: _notificationsOn,
                        activeThumbColor: AppColors.teal,
                        onChanged: (v) => setState(() => _notificationsOn = v),
                      ),
                    ),
                    _settingsTile(
                      icon: Icons.dark_mode_outlined,
                      label: 'الوضع الليلي',
                      trailing: Switch(
                        value: _darkModeOn,
                        activeThumbColor: AppColors.teal,
                        onChanged: (v) {
                          setState(() => _darkModeOn = v);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('التبديل الفعلي للثيم يحتاج ربطًا لاحقًا')),
                          );
                        },
                      ),
                    ),
                  ]),
                  const SizedBox(height: 22),
                  _sectionLabel('عام'),
                  const SizedBox(height: 10),
                  _buildGroup([
                    _settingsTile(
                      icon: Icons.info_outline_rounded,
                      label: 'من نحن',
                      trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
                      onTap: () => _stub(context, 'من نحن'),
                    ),
                    _settingsTile(
                      icon: Icons.description_outlined,
                      label: 'شروط الاستخدام',
                      trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
                      onTap: () => _stub(context, 'شروط الاستخدام'),
                    ),
                    _settingsTile(
                      icon: Icons.privacy_tip_outlined,
                      label: 'سياسة الخصوصية',
                      trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
                      onTap: () => _stub(context, 'سياسة الخصوصية'),
                    ),
                  ]),
                  const SizedBox(height: 22),
                  _buildLogoutTile(context),
                ],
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
            child: Text('الإعدادات',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.ink)),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.tealMist,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: const Text('ح',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: AppColors.tealDeep)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حامد',
                    style: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink)),
                SizedBox(height: 4),
                Text('hamed@example.com',
                    style: TextStyle(fontSize: 12, color: AppColors.inkSoft)),
              ],
            ),
          ),
          const Icon(Icons.chevron_left_rounded, color: AppColors.inkSoft),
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

  Widget _buildGroup(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < tiles.length; i++) ...[
            tiles[i],
            if (i != tiles.length - 1)
              const Divider(height: 1, indent: 54, color: Color(0xFFF0EDE3)),
          ],
        ],
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String label,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.inkSoft),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.ink)),
            ),
            trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutTile(BuildContext context) {
    return InkWell(
      onTap: () => _stub(context, 'تسجيل الخروج'),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: const Row(
          children: [
            Icon(Icons.logout_rounded, size: 20, color: AppColors.falseColor),
            SizedBox(width: 14),
            Text('تسجيل الخروج',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.falseColor)),
          ],
        ),
      ),
    );
  }

  void _stub(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label — قيد الإنشاء')),
    );
  }
}