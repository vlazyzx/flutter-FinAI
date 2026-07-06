import 'package:flutter/material.dart';

class SplashLogoBlock extends StatelessWidget {
  const SplashLogoBlock({
    super.key,
    required this.opacity,
    required this.scale,
    required this.subtitleOpacity,
    required this.primary,
    required this.secondary,
    required this.titleColor,
    required this.subtitleColor,
  });

  final double opacity;
  final double scale;
  final double subtitleOpacity;
  final Color primary;
  final Color secondary;
  final Color titleColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [primary, secondary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.3),
                    blurRadius: 50,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.account_balance,
                  size: 48,
                  color: Colors.white,
                ),
              ),
            ),
            Text(
              'FinAI',
              style: TextStyle(
                fontSize: 34,
                height: 41 / 34,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.68,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 8),
            Opacity(
              opacity: subtitleOpacity.clamp(0, 1),
              child: Text(
                'Secure Intelligence',
                style: TextStyle(
                  fontSize: 16,
                  height: 24 / 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.4,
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
