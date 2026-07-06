import 'dart:ui';

import 'package:flutter/material.dart';

class AuthBackgroundGlow extends StatelessWidget {
  const AuthBackgroundGlow({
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
              top: -96 + primaryGlowOffset.dy,
              left: -80 + primaryGlowOffset.dx,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: primaryColor,
                  ),
                ),
              ),
            ),
            Positioned(
              right: -88 + secondaryGlowOffset.dx,
              bottom: -96 + secondaryGlowOffset.dy,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                child: Container(
                  width: 280,
                  height: 280,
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
