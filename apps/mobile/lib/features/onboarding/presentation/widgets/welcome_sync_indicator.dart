import 'package:flutter/material.dart';

class WelcomeSyncIndicator extends StatelessWidget {
  const WelcomeSyncIndicator({
    super.key,
    required this.textColor,
    required this.dotColor,
    required this.pulseScale,
    required this.pulseOpacity,
  });

  final Color textColor;
  final Color dotColor;
  final double pulseScale;
  final double pulseOpacity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          'Syncing Real-time Market Insights',
          style: TextStyle(
            fontSize: 12,
            height: 16 / 12,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 12,
          height: 12,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.scale(
                scale: pulseScale,
                child: Opacity(
                  opacity: pulseOpacity.clamp(0, 1),
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
