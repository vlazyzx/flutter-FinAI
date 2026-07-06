import 'package:flutter/material.dart';

class WelcomeActionSection extends StatelessWidget {
  const WelcomeActionSection({
    super.key,
    required this.opacity,
    required this.offsetY,
    required this.headlineColor,
    required this.legalColor,
    required this.primaryButtonBackground,
    required this.primaryButtonForeground,
    required this.secondaryButtonForeground,
    required this.secondaryButtonBackground,
    required this.onGetStarted,
    required this.onLogin,
  });

  final double opacity;
  final double offsetY;
  final Color headlineColor;
  final Color legalColor;
  final Color primaryButtonBackground;
  final Color primaryButtonForeground;
  final Color secondaryButtonForeground;
  final Color secondaryButtonBackground;
  final VoidCallback onGetStarted;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Transform.translate(
        offset: Offset(0, offsetY),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Your Financial Journey Starts Here',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  height: 26 / 20,
                  fontWeight: FontWeight.w700,
                  color: headlineColor,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      primaryButtonBackground,
                      primaryButtonBackground.withValues(alpha: 0.85),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: primaryButtonBackground.withValues(alpha: 0.39),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: onGetStarted,
                    child: Center(
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 18,
                          height: 24 / 18,
                          fontWeight: FontWeight.w600,
                          color: primaryButtonForeground,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: Material(
                color: secondaryButtonBackground,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onLogin,
                  child: Center(
                    child: Text(
                      'Log In',
                      style: TextStyle(
                        fontSize: 18,
                        height: 24 / 18,
                        fontWeight: FontWeight.w600,
                        color: secondaryButtonForeground,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Opacity(
                opacity: 0.7,
                child: Text(
                  'By continuing, you agree to our Terms of Service and Privacy Policy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    height: 14 / 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.55,
                    color: legalColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
