import 'package:flutter/material.dart';

import '../expanse/expanse.dart';
import 'card_child.dart';


class CardBuilder extends StatelessWidget {
  const CardBuilder(
      {super.key, required this.expenseList, required this.removeExpense});
  final List<Expense> expenseList;
  final Function(Expense item) removeExpense;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Dismissible(
          onDismissed: (dismissDirection) {
            removeExpense(expenseList[index]);
          },
          key: GlobalObjectKey(expenseList[index]),
          background: Container(
            alignment: Alignment.centerRight,
            decoration: const BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(
                Radius.circular(12),
              ),
            ),
            child:  const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Delete',style:TextStyle(fontSize: 18,),),
            ),

          ),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: CardChild(
              singleExpance: expenseList[index],
            ),
          ),
        );
      },
      itemCount: expenseList.length,
    );
  }
}
