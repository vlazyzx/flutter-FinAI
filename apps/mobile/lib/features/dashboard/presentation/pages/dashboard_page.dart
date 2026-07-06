import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.account_balance_wallet_outlined, size: 56),
              SizedBox(height: 16),
              Text(
                'Dashboard Placeholder',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111C2D),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Auth success. Next step: build dashboard home.',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF727786),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
