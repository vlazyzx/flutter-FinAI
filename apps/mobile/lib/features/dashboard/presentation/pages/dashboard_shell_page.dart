import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/ai_advisor/presentation/pages/ai_advisor_page.dart';
import 'package:mobile/features/analytics/presentation/pages/analytics_page.dart';
import 'package:mobile/features/dashboard/presentation/pages/dashboard_home_page.dart';
import 'package:mobile/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:mobile/features/dashboard/presentation/state/dashboard_state.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_fab_menu_item.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_footer_nav.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:mobile/features/dashboard/presentation/widgets/dashboard_multi_action_fab.dart';
import 'package:mobile/features/profile/presentation/pages/profile_page.dart';
import 'package:mobile/features/transactions/presentation/pages/transaction_detail_page.dart';
import 'package:mobile/features/transactions/presentation/pages/transactions_page.dart';
import 'package:mobile/features/transactions/presentation/providers/transactions_provider.dart';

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
  late int _currentIndex;
  bool _isBalanceVisible = true;
  bool _isFabOpen = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashboardControllerProvider.notifier).loadDashboard();
      ref.read(transactionsControllerProvider.notifier).loadTransactions();
    });
  }

  Future<void> _handleTabSelected(int index) async {
    setState(() {
      _currentIndex = index;
      _isFabOpen = false;
    });

    if (index == 0) {
      await ref.read(dashboardControllerProvider.notifier).refreshDashboard();
    }

    if (index == 1) {
      await ref.read(transactionsControllerProvider.notifier).refreshTransactions();
    }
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

  Future<void> _openAiAdvisor() async {
    _closeFab();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AIAdvisorPage(
          userName:
              ref.read(dashboardControllerProvider).user?.fullName ?? 'FinAI User',
          avatarUrl: ref.read(dashboardControllerProvider).user?.avatarUrl,
        ),
      ),
    );

    if (!mounted) {
      return;
    }

    await ref.read(dashboardControllerProvider.notifier).refreshDashboard();
    await ref.read(transactionsControllerProvider.notifier).refreshTransactions();
  }

  Future<void> _openReceiptScanner() async {
    _closeFab();
    await _handleTabSelected(1);
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardControllerProvider);
    final footerOverlayHeight = _isFabOpen ? 220.0 : 112.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      body: SafeArea(
        bottom: false,
        child: Stack(
          clipBehavior: Clip.none,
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
                    padding: EdgeInsets.only(bottom: footerOverlayHeight),
                    child: _buildBody(dashboardState),
                  ),
                ),
              ],
            ),
            if (_isFabOpen)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: _closeFab,
                ),
              ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DashboardFooterNav(
                currentIndex: _currentIndex,
                onTabSelected: (index) {
                  _handleTabSelected(index);
                },
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 72,
              child: IgnorePointer(
                ignoring: !_isFabOpen,
                child: AnimatedOpacity(
                  opacity: _isFabOpen ? 1 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: AnimatedSlide(
                    offset: _isFabOpen ? Offset.zero : const Offset(0, 0.08),
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: AnimatedScale(
                      scale: _isFabOpen ? 1 : 0.96,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DashboardFabMenuItem(
                            label: 'AI Advisor',
                            icon: Icons.psychology_rounded,
                            iconBackgroundColor: const Color(0xFF008735),
                            iconColor: const Color(0xFFF7FFF2),
                            onTap: _openAiAdvisor,
                          ),
                          const SizedBox(height: 10),
                          DashboardFabMenuItem(
                            label: 'Receipt Scanner',
                            icon: Icons.receipt_long_rounded,
                            iconBackgroundColor: const Color(0xFFDEE8FF),
                            iconColor: const Color(0xFF0057C1),
                            onTap: _openReceiptScanner,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 18,
              child: Center(
                child: DashboardMultiActionFab(
                  isOpen: _isFabOpen,
                  onToggle: _toggleFab,
                ),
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
          onTransactionTap: (transaction) async {
            await Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TransactionDetailPage(transaction: transaction),
              ),
            );

            if (!mounted) {
              return;
            }

            await ref
                .read(transactionsControllerProvider.notifier)
                .refreshTransactions();
            await ref.read(dashboardControllerProvider.notifier).refreshDashboard();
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
        return 'Transactions';
      case 2:
        return 'Insights';
      case 3:
        return 'Profile';
      default:
        return 'Home';
    }
  }
}
