// import 'package:expanses_tracker/expanse/expanse.dart';
// import 'package:flutter/material.dart';
//
// final classVariable=TotalExpenseHelper();
//
// class CustomFractionalContainer extends StatefulWidget {
//
//   const CustomFractionalContainer({super.key,required this.totalExpense});
//
//   final totalExpense;
//   @override
//   State<CustomFractionalContainer> createState() => _CustomFractionalContainerState();
// }
//
// class _CustomFractionalContainerState extends State<CustomFractionalContainer> {
//   @override
//   void initState() {
//     getTotal=classVariable.getTotalExpense(widget.totalExpense);
//     super.initState();
//   }
//   double getTotal=0;
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//           classVariable.collectExpenseCount.map((categoryName,count){
//           return Column(
//
//           )
//         }),
//       ],
//     );
//   }
// }
//
//
// class TotalExpenseHelper{
//     double totalExpense=0;
//     Map<String,double> collectExpenseCount={};
//     double getTotalExpense(Expense item){
//       double amount=double.tryParse(item.amount)!;
//        collectExpenseCount[item.category.toString()]=collectExpenseCount[item.category.toString()]!+amount;
//         return totalExpense+amount;
//     }
//     void get collectedExpense{
//       List<List<Object>> l1;
//       collectExpenseCount.forEach((key,val)=>l1.add({key,val}));
//     }
// }