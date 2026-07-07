import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_fab_menu_item.dart';

class DashboardMultiActionFab extends StatelessWidget {
  const DashboardMultiActionFab({
    super.key,
    required this.isOpen,
    required this.onToggle,
    required this.onAiAdvisorTap,
    required this.onReceiptScannerTap,
  });

  final bool isOpen;
  final VoidCallback onToggle;
  final VoidCallback onAiAdvisorTap;
  final VoidCallback onReceiptScannerTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 66,
            child: AnimatedOpacity(
              opacity: isOpen ? 1 : 0,
              duration: const Duration(milliseconds: 220),
              child: AnimatedSlide(
                offset: isOpen ? Offset.zero : const Offset(0, 0.08),
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: IgnorePointer(
                  ignoring: !isOpen,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DashboardFabMenuItem(
                        label: 'AI Advisor',
                        icon: Icons.psychology_rounded,
                        iconBackgroundColor: const Color(0xFF008735),
                        iconColor: const Color(0xFFF7FFF2),
                        onTap: onAiAdvisorTap,
                      ),
                      const SizedBox(height: 10),
                      DashboardFabMenuItem(
                        label: 'Receipt Scanner',
                        icon: Icons.receipt_long_rounded,
                        iconBackgroundColor: const Color(0xFFDEE8FF),
                        iconColor: const Color(0xFF0057C1),
                        onTap: onReceiptScannerTap,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: onToggle,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF0057C1),
                    border: Border.all(
                      color: const Color(0xFFF9F9FF),
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0057C1).withValues(alpha: 0.22),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    isOpen
                        ? Icons.close_rounded
                        : Icons.qr_code_scanner_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Scan',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0057C1),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
