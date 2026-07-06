import 'package:flutter/material.dart';

class WelcomeChartBars extends StatelessWidget {
  const WelcomeChartBars({
    super.key,
    required this.barHeights,
    required this.barColors,
  });

  final List<double> barHeights;
  final List<Color> barColors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(barHeights.length * 2 - 1, (index) {
        if (index.isOdd) {
          return const SizedBox(width: 8);
        }

        final barIndex = index ~/ 2;

        return Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: barHeights[barIndex],
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration: BoxDecoration(
                  color: barColors[barIndex],
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
