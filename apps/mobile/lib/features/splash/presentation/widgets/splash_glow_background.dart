import 'dart:ui';

import 'package:flutter/material.dart';

class SplashGlowBackground extends StatelessWidget {
  const SplashGlowBackground({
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
              left: -80 + primaryGlowOffset.dx,
              child: _GlowOrb(
                size: 400,
                color: primaryColor,
              ),
            ),
            Positioned(
              right: -20 + secondaryGlowOffset.dx,
              bottom: -160 + secondaryGlowOffset.dy,
              child: _GlowOrb(
                size: 600,
                color: secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
