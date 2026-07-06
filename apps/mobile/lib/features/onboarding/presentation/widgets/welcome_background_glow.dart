import 'dart:ui';

import 'package:flutter/material.dart';

class WelcomeBackgroundGlow extends StatelessWidget {
  const WelcomeBackgroundGlow({
    super.key,
    required this.primaryGlowOffset,
    required this.secondaryGlowOffset,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final Offset primaryGlowOffset;
  final Offset secondaryGlowOffset;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: -80 + primaryGlowOffset.dy,
              right: -100 + primaryGlowOffset.dx,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: primaryColor,
                  ),
                ),
              ),
            ),
            Positioned(
              left: -80 + secondaryGlowOffset.dx,
              bottom: -60 + secondaryGlowOffset.dy,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: Container(
                  width: 256,
                  height: 256,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: secondaryColor,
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
