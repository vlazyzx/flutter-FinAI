import 'package:flutter/material.dart';

class SplashProgressBar extends StatelessWidget {
  const SplashProgressBar({
    super.key,
    required this.progress,
    required this.trackColor,
    required this.fillColor,
  });

  final double progress;
  final Color trackColor;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 4,
      child: Stack(
        children: [
          ColoredBox(color: trackColor),
          FractionallySizedBox(
            widthFactor: progress.clamp(0, 1),
            alignment: Alignment.centerLeft,
            child: ColoredBox(color: fillColor),
          ),
        ],
      ),
    );
  }
}
