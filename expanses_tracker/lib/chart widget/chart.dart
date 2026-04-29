import 'package:expanses_tracker/chart%20widget/chart_child.dart';
import 'package:flutter/material.dart';

import '../expanse/expanse.dart';
import 'expense_bucket.dart';

class Chart extends StatefulWidget {
  const Chart({super.key,required this.expenseBuckets});
  final List<ExpenseBucket> expenseBuckets;
  @override
  State<Chart> createState() => _ChartBarState();
}

class _ChartBarState extends State<Chart> {

  double get maxTotalExpense {
    double maxTotalExpense = 0;

    for (final bucket in widget.expenseBuckets) {
      if (bucket.totalAmount > maxTotalExpense) {
        maxTotalExpense = bucket.totalAmount;
      }
    }

    return maxTotalExpense;
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Container(
      margin:const EdgeInsets.symmetric(vertical: 5,horizontal: 16),
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius:const BorderRadius.all(Radius.circular(12),),
        gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primaryContainer.withOpacity(1),
              Theme.of(context).colorScheme.primary.withOpacity(0.0)
            ],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children:widget.expenseBuckets.map((bucket)=>
              ChartChild(
                    fill:bucket.totalAmount==0 ? 0:bucket.totalAmount/maxTotalExpense,
                    amount:bucket.totalAmount,
                ),
              ).toList(),
            ),
          ),
          const SizedBox(height: 8,),
          Row(
                children:widget.expenseBuckets
                    .map(
                      (bucket) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        categoryIcons[bucket.category.name],
                        color: isDarkMode
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context)
                            .colorScheme
                            .onPrimaryContainer
                            .withOpacity(0.7),
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
          const SizedBox(height: 8,),
            ],
      ),
    );
  }
}
