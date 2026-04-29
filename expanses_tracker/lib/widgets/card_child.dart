import 'package:flutter/material.dart';

import '../expanse/expanse.dart';
import 'package:intl/intl.dart';

const TextStyle textStyle= TextStyle(fontSize: 18,fontWeight: FontWeight.normal,);
final formatter=DateFormat.yMd();
class CardChild extends StatelessWidget {
    const CardChild({super.key,required this.singleExpance});

   static List<IconData> iconList=[Icons.movie,Icons.work,Icons.food_bank,Icons.travel_explore];

  final Expense singleExpance;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 16),
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(singleExpance.title,style:const TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w600),),
              const Spacer(),
              Text(formatter.format(singleExpance.date),style: textStyle,),
            ],
          ),
          const SizedBox(height: 6,),
          Row(
            children: [
              Text(
                "\$ ${double.tryParse(singleExpance.amount)!.toStringAsFixed(2)}",style: textStyle,),
              const Spacer(),
              Icon(categoryIcons[singleExpance.category]),
              const SizedBox(width: 6,),
              Text(singleExpance.category,style: textStyle,),
            ],
          )
        ],
      ),
    );
  }
}
