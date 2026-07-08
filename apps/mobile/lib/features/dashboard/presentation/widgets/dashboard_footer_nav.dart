import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_nav_item.dart';

class DashboardFooterNav extends StatelessWidget {
  const DashboardFooterNav({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;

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
                  onTap: () => onTabSelected(0),
                ),
              ),
              Expanded(
                child: DashboardNavItem(
                  label: 'Transactions',
                  icon: Icons.receipt_long_rounded,
                  isActive: currentIndex == 1,
                  onTap: () => onTabSelected(1),
                ),
              ),
              const SizedBox(width: 92),
              Expanded(
                child: DashboardNavItem(
                  label: 'Insights',
                  icon: Icons.insert_chart_outlined_rounded,
                  isActive: currentIndex == 2,
                  onTap: () => onTabSelected(2),
                ),
              ),
              Expanded(
                child: DashboardNavItem(
                  label: 'Profile',
                  icon: Icons.person_outline_rounded,
                  isActive: currentIndex == 3,
                  onTap: () => onTabSelected(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
