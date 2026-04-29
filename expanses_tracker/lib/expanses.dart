import 'package:expanses_tracker/widgets/card_builder.dart';
import 'package:expanses_tracker/widgets/model_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'chart widget/chart.dart';
import 'chart widget/expense_bucket.dart';
import 'expanse/expanse.dart';

class Expanses extends StatefulWidget {
   const Expanses({super.key,});
  @override
  State<Expanses> createState() => _ExpansesState();
}

class _ExpansesState extends State<Expanses> {
  final List<Expense> _expenseList = [];
  List<ExpenseBucket> expenseBucket=[ExpenseBucket(Category.travel),
                                      ExpenseBucket(Category.food),
                                      ExpenseBucket(Category.leisure),
                                      ExpenseBucket(Category.work),
                                      ];
  expenseBucketAdd(Expense element){
    int index=0;
    for(int i=0;i<expenseBucket.length;i++){
      if(expenseBucket[i].category.name==element.category){
        index=i;
        break;
      }
    }
    return index;
  }

  void removeExpense(Expense item) {
    final position = _expenseList.indexOf(item);
    setState(() {
      _expenseList.removeAt(position);
      expenseBucket[expenseBucketAdd(item)].removeAmount(double.parse(item.amount));
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(
          seconds: 3,
        ),
        content: Text("${item.title} Expense deleted"),
        elevation: 10,
        action: SnackBarAction(
            label: "cancel",
            onPressed: () {
              setState(() {
                _expenseList.insert(position, item);
                expenseBucket[expenseBucketAdd(item)].addAmount(double.parse(item.amount));
              });
            }),
      ),
    );
  }

  _openModelBottomSheet() {
    print("width:${MediaQuery.of(context).size.width}");
    showModalBottomSheet(
        useSafeArea: true,
        isScrollControlled: true,
        context: context,
        builder: (ctx) {

          return LayoutBuilder(
            builder: (ctx,BoxConstraints boxconstraints){
              print("max width ${boxconstraints.maxWidth}");
              return ModelBottomSheet(
                collectExpense: _saveExpense,
              );
            },
          );
        });
  }


  void _saveExpense(Expense element) {
    setState(() {
      _expenseList.add(element);
      expenseBucket[expenseBucketAdd(element)].addAmount(double.parse(element.amount));
    });
  }

bool isDark=false;

  @override
  Widget build(BuildContext context) {

    final width=MediaQuery.of(context).size.width;
    Widget expenseitem = const Center(
      child: Text(
        "No expense found start adding some!",
        style: TextStyle(
          fontSize: 16,
        ),
      ),
    );
    if (_expenseList.isNotEmpty) {
      expenseitem = CardBuilder(
        expenseList: _expenseList,
        removeExpense: removeExpense,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Expenses App",
        ),
        actions: [
          Transform.scale(
            scale: 0.9,
            child: Switch(
                value:isDark ,
                onChanged:(value){
                  setState(() {
                    isDark=value;
                  });
                   },
              activeColor: Theme.of(context).secondaryHeaderColor,
              activeTrackColor: Colors.black,
              thumbIcon:
              const WidgetStatePropertyAll<Icon>(Icon(Icons.brightness_4),),
            ),
          ),
          IconButton(
            onPressed: _openModelBottomSheet,
            icon:  Icon(
              Icons.add,
              color: MediaQuery.of(context).platformBrightness == Brightness.dark?Colors.black:Colors.white,
            ),
          ),
        ],
      ),
      body:width<600? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Chart(expenseBuckets: expenseBucket,),
        Expanded(child: expenseitem),
      ]):Row(children: [
        Expanded(child: Chart(expenseBuckets: expenseBucket,)),
        Expanded(child: expenseitem),
      ],),
    );
  }
}
