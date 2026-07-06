import 'package:flutter/material.dart';

class AuthPasswordField extends StatelessWidget {
  const AuthPasswordField({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.controller,
    required this.obscureText,
    required this.onToggleVisibility,
    required this.opacity,
    required this.offsetY,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController controller;
  final bool obscureText;
  final VoidCallback onToggleVisibility;
  final double opacity;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    const outlineVariant = Color(0xFFC1C6D7);
    const surfaceContainerLowest = Color(0xFFFFFFFF);
    const primary = Color(0xFF0057C1);
    const outline = Color(0xFF727786);
    const onSurface = Color(0xFF111C2D);

    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Transform.translate(
        offset: Offset(0, offsetY),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  height: 16 / 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.24,
                  color: Color(0xFF414755),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              obscureText: obscureText,
              style: const TextStyle(
                fontSize: 14,
                height: 20 / 14,
                color: onSurface,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: outlineVariant),
                prefixIcon: Icon(icon, color: outline),
                suffixIcon: IconButton(
                  onPressed: onToggleVisibility,
                  icon: Icon(
                    obscureText ? Icons.visibility : Icons.visibility_off,
                    color: outlineVariant,
                  ),
                ),
                filled: true,
                fillColor: surfaceContainerLowest,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: outlineVariant),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
