import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_chart_bars.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_sync_indicator.dart';

class WelcomeFinancePreviewCard extends StatelessWidget {
  const WelcomeFinancePreviewCard({
    super.key,
    required this.opacity,
    required this.offsetY,
    required this.scale,
    required this.backgroundColor,
    required this.borderColor,
    required this.shadowColor,
    required this.labelColor,
    required this.balanceColor,
    required this.accentColor,
    required this.accentSoftColor,
    required this.successBackgroundColor,
    required this.successIconColor,
    required this.syncDotColor,
    required this.syncPulseScale,
    required this.syncPulseOpacity,
  });

  final double opacity;
  final double offsetY;
  final double scale;
  final Color backgroundColor;
  final Color borderColor;
  final Color shadowColor;
  final Color labelColor;
  final Color balanceColor;
  final Color accentColor;
  final Color accentSoftColor;
  final Color successBackgroundColor;
  final Color successIconColor;
  final Color syncDotColor;
  final double syncPulseScale;
  final double syncPulseOpacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Transform.translate(
        offset: Offset(0, offsetY),
        child: Transform.scale(
          scale: scale,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: borderColor),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor,
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Balance',
                                style: TextStyle(
                                  fontSize: 11,
                                  height: 14 / 11,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1,
                                  color: labelColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                r'$42,920.50',
                                style: TextStyle(
                                  fontSize: 24,
                                  height: 30 / 24,
                                  fontWeight: FontWeight.w600,
                                  color: balanceColor,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: successBackgroundColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.trending_up,
                                size: 20,
                                color: successIconColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        height: 80,
                        child: WelcomeChartBars(
                          barHeights: const [0.40, 0.60, 0.50, 0.85, 0.70],
                          barColors: [
                            accentSoftColor,
                            accentColor.withValues(alpha: 0.40),
                            accentColor.withValues(alpha: 0.30),
                            accentColor,
                            accentColor.withValues(alpha: 0.60),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      WelcomeSyncIndicator(
                        textColor: accentColor,
                        dotColor: syncDotColor,
                        pulseScale: syncPulseScale,
                        pulseOpacity: syncPulseOpacity,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
