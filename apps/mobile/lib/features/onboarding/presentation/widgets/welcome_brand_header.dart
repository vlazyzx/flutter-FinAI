import 'package:flutter/material.dart';

class WelcomeBrandHeader extends StatelessWidget {
  const WelcomeBrandHeader({
    super.key,
    required this.opacity,
    required this.offsetY,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.titleColor,
    required this.subtitleColor,
  });

  final double opacity;
  final double offsetY;
  final Color iconBackgroundColor;
  final Color iconColor;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Transform.translate(
        offset: Offset(0, offsetY),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: iconBackgroundColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: iconBackgroundColor.withValues(alpha: 0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.account_balance,
                  size: 32,
                  color: iconColor,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'FinAI',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 34,
                height: 41 / 34,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.68,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Text(
                'Empowering your wealth with precision intelligence.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 24 / 16,
                  fontWeight: FontWeight.w400,
                  color: subtitleColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
