import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/analytics/presentation/pages/analytics_page.dart';
import 'package:mobile/features/dashboard/presentation/pages/dashboard_home_page.dart';
import 'package:mobile/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:mobile/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_footer_nav.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:mobile/features/profile/presentation/pages/profile_page.dart';
import 'package:mobile/features/transactions/presentation/pages/transactions_page.dart';

class DashboardShellPage extends ConsumerStatefulWidget {
  const DashboardShellPage({
    super.key,
    this.initialIndex = 0,
  });

  final int initialIndex;

  @override
  ConsumerState<DashboardShellPage> createState() => _DashboardShellPageState();
}

class _DashboardShellPageState extends ConsumerState<DashboardShellPage> {
  static const _footerOverlayHeight = 96.0;

  late int _currentIndex;
  bool _isBalanceVisible = true;
  bool _isFabOpen = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashboardControllerProvider.notifier).loadDashboard();
    });
  }

  void _handleTabSelected(int index) {
    setState(() {
      _currentIndex = index;
      _isFabOpen = false;
    });
  }

  void _toggleFab() {
    setState(() {
      _isFabOpen = !_isFabOpen;
    });
  }

  void _closeFab() {
    if (!_isFabOpen) {
      return;
    }

    setState(() {
      _isFabOpen = false;
    });
  }

  void _openAiAdvisor() {
    setState(() {
      _currentIndex = 2;
      _isFabOpen = false;
    });
  }

  void _openReceiptScanner() {
    setState(() {
      _currentIndex = 1;
      _isFabOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                DashboardHeader(
                  userName: dashboardState.user?.fullName ?? 'FinAI User',
                  greeting: 'Good morning,',
                  avatarUrl: dashboardState.user?.avatarUrl,
                  onProfileTap: () {
                    _handleTabSelected(3);
                  },
                  onNotificationTap: () {},
                  title: _titleForIndex(_currentIndex),
                  showGreeting: _currentIndex == 0,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: _footerOverlayHeight),
                    child: _buildBody(dashboardState),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DashboardFooterNav(
                currentIndex: _currentIndex,
                onTabSelected: _handleTabSelected,
                isFabOpen: _isFabOpen,
                onFabToggle: _toggleFab,
                onCloseFab: _closeFab,
                onAiAdvisorTap: _openAiAdvisor,
                onReceiptScannerTap: _openReceiptScanner,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(DashboardState state) {
    if (state.status == DashboardStatus.loading ||
        state.status == DashboardStatus.idle) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == DashboardStatus.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.message ?? 'Failed to load dashboard',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  ref.read(dashboardControllerProvider.notifier).loadDashboard();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final summary = state.summary;
    if (summary == null) {
      return const Center(child: Text('No dashboard data available'));
    }

    return IndexedStack(
      index: _currentIndex,
      children: [
        DashboardHomePage(
          balance: summary.totalBalance,
          currency: summary.currency,
          monthlyProfitPercent: summary.monthlyProfitPercent,
          activeAssetsLabel: summary.activeAssetsLabel,
          isBalanceVisible: _isBalanceVisible,
          onToggleBalanceVisibility: () {
            setState(() {
              _isBalanceVisible = !_isBalanceVisible;
            });
          },
          onIncomeTap: () {},
          onExpenseTap: () {},
          onScanTap: _openReceiptScanner,
          onAiAdvisorTap: _openAiAdvisor,
          onViewAnalysisTap: () {
            _handleTabSelected(2);
          },
          insightTitle: summary.insightTitle,
          insightDescription: summary.insightDescription,
          transactions: state.transactions,
          onViewAllTransactionsTap: () {
            _handleTabSelected(1);
          },
          onTransactionTap: (_) {
            _handleTabSelected(1);
          },
        ),
        const TransactionsPage(),
        const AnalyticsPage(),
        const ProfilePage(),
      ],
    );
  }

  String _titleForIndex(int index) {
    switch (index) {
      case 1:
        return 'Receipt Scanner';
      case 2:
        return 'AI Advisor';
      case 3:
        return 'Profile';
      default:
        return 'Home';
    }
  }
}
