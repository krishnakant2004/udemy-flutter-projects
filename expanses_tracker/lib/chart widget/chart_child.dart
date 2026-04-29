import 'package:flutter/material.dart';

class ChartChild extends StatelessWidget {
  const ChartChild({super.key, required this.fill, required this.amount});

  final double fill;
  final double amount;
  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: FractionallySizedBox(
          heightFactor: fill,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
              color: isDarkMode
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary.withOpacity(0.65),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                amount.toStringAsFixed(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
