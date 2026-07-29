import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

Widget buildAuthLabel(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.ink),
    ),
  );
}

Widget buildAuthTextField({
  required TextEditingController controller,
  required String hint,
  TextInputType? keyboardType,
  IconData? icon,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    style: const TextStyle(fontSize: 14.5, color: AppColors.ink),
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon, size: 19, color: const Color(0xFF9A9484)) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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

Widget buildAuthPasswordField({
  required TextEditingController controller,
  required bool obscure,
  required VoidCallback onToggle,
  ValueChanged<String>? onChanged,
}) {
  return TextField(
    controller: controller,
    obscureText: obscure,
    onChanged: onChanged,
    style: const TextStyle(fontSize: 15, color: AppColors.ink, letterSpacing: 2),
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      suffixIcon: IconButton(
        icon: Icon(
          obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 20,
          color: const Color(0xFF7E8A90),
        ),
        onPressed: onToggle,
      ),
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

Widget buildAuthDivider() {
  return Row(
    children: [
      const Expanded(child: Divider(color: AppColors.line)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Text('أو', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
      ),
      const Expanded(child: Divider(color: AppColors.line)),
    ],
  );
}