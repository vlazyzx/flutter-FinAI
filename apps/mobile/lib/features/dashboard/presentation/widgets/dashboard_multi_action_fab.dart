import 'package:flutter/material.dart';

class DashboardMultiActionFab extends StatelessWidget {
  const DashboardMultiActionFab({
    super.key,
    required this.isOpen,
    required this.onToggle,
  });

  final bool isOpen;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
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
            child: AnimatedRotation(
              turns: isOpen ? 0.125 : 0,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: Icon(
                isOpen ? Icons.close_rounded : Icons.qr_code_scanner_rounded,
                color: Colors.white,
                size: 28,
              ),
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
    );
  }
}
