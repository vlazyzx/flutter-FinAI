import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.prefixText,
    required this.actionText,
    required this.onTap,
    required this.opacity,
    required this.offsetY,
  });

  final String prefixText;
  final String actionText;
  final VoidCallback onTap;
  final double opacity;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Transform.translate(
        offset: Offset(0, offsetY),
        child: Center(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 14,
                height: 20 / 14,
                color: Color(0xFF727786),
              ),
              children: [
                TextSpan(text: prefixText),
                TextSpan(
                  text: actionText,
                  style: const TextStyle(
                    color: Color(0xFF0057C1),
                    fontWeight: FontWeight.w700,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = onTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
