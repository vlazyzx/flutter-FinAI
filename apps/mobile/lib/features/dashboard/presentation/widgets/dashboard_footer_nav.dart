import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_multi_action_fab.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_nav_item.dart';

class DashboardFooterNav extends StatelessWidget {
  const DashboardFooterNav({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.isFabOpen,
    required this.onFabToggle,
    required this.onCloseFab,
    required this.onAiAdvisorTap,
    required this.onReceiptScannerTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final bool isFabOpen;
  final VoidCallback onFabToggle;
  final VoidCallback onCloseFab;
  final VoidCallback onAiAdvisorTap;
  final VoidCallback onReceiptScannerTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        border: const Border(top: BorderSide(color: Color(0xFFE7EEFF))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: DashboardNavItem(
                  label: 'Home',
                  icon: Icons.home_rounded,
                  isActive: currentIndex == 0,
                  onTap: () {
                    onCloseFab();
                    onTabSelected(0);
                  },
                ),
              ),
              Expanded(
                child: DashboardNavItem(
                  label: 'Transactions',
                  icon: Icons.receipt_long_rounded,
                  isActive: currentIndex == 1,
                  onTap: () {
                    onCloseFab();
                    onTabSelected(1);
                  },
                ),
              ),
              SizedBox(
                width: 88,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Transform.translate(
                    offset: const Offset(0, -10),
                    child: DashboardMultiActionFab(
                      isOpen: isFabOpen,
                      onToggle: onFabToggle,
                      onAiAdvisorTap: () {
                        onCloseFab();
                        onAiAdvisorTap();
                      },
                      onReceiptScannerTap: () {
                        onCloseFab();
                        onReceiptScannerTap();
                      },
                    ),
                  ),
                ),
              ),
              Expanded(
                child: DashboardNavItem(
                  label: 'Insights',
                  icon: Icons.insert_chart_outlined_rounded,
                  isActive: currentIndex == 2,
                  onTap: () {
                    onCloseFab();
                    onTabSelected(2);
                  },
                ),
              ),
              Expanded(
                child: DashboardNavItem(
                  label: 'Profile',
                  icon: Icons.person_outline_rounded,
                  isActive: currentIndex == 3,
                  onTap: () {
                    onCloseFab();
                    onTabSelected(3);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
