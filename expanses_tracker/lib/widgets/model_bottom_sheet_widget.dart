import 'package:flutter/material.dart';
import '../expanse/expanse.dart';

import 'package:intl/intl.dart';
final formatter=DateFormat.yMd();

class ModelBottomSheet extends StatefulWidget {
 const ModelBottomSheet({super.key,required this.collectExpense});
 final void Function(Expense) collectExpense;


  @override
  State<ModelBottomSheet> createState() => _ModelBottomSheetState();
}

class _ModelBottomSheetState extends State<ModelBottomSheet> {
  final _saveTitleController = TextEditingController();
  final _saveAmountController = TextEditingController();
  DateTime? selecteddate;
  String dropdownitem = Category.leisure.name;
  var datepick = "No date selected";

  void currentDatePicker() async {
    final now = DateTime.now();
    final firstdate = DateTime(now.year - 1, now.month, now.day);
    selecteddate =
    await showDatePicker(context: context, firstDate: firstdate, lastDate: now);
    if (selecteddate != null) {
      setState(() {
        datepick = formatter.format(selecteddate!);
      });
    }
  }

  void saveItem() {
    final amount = double.tryParse(_saveAmountController.text);
    final amountValid = amount == null || amount < 0;
    if (_saveTitleController.text
        .trim()
        .isEmpty || amountValid || selecteddate == null) {
      showDialog(context: context,
        builder: (ctx) {
          return AlertDialog(title: const Text("Invalid Input"),
            content: const Text("please make sure all the property are filled"),
            actions: [
              ElevatedButton(onPressed: () {
                Navigator.pop(context);
              }, child: const Text("ok"),),
            ],
          );
        },
      );
      return;
    }
    widget.collectExpense(Expense(title: _saveTitleController.text.trim(),
      amount: _saveAmountController.text.trim(),
      date: selecteddate!,
      category: dropdownitem,),);
    dispose;
    Navigator.pop(context);
  }


  @override
  void dispose() {
    _saveTitleController.dispose();
    _saveAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (ctx, BoxConstraints boxConstrints) {
          final bottom = MediaQuery
              .of(context)
              .viewInsets
              .bottom;
          final width = boxConstrints.maxWidth;
          return Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottom),
            child: SizedBox(
              height: MediaQuery
                  .of(context)
                  .size
                  .height,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10,),
                    if(width > 600)
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              maxLength: 50,
                              controller: _saveTitleController,
                              keyboardType: TextInputType.name,
                              decoration: const InputDecoration(
                                label: Text('title'),
                              ),
                            ),
                          ),
                          SizedBox(width: 16,),
                          Expanded(
                            child: TextField(
                              controller: _saveAmountController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                label: Text('amount'),
                                prefixText: "\$ ",
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      TextField(
                        maxLength: 50,
                        controller: _saveTitleController,
                        keyboardType: TextInputType.name,
                        decoration: const InputDecoration(
                          label: Text('title'),
                        ),
                      ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _saveAmountController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              label: Text('amount'),
                              prefixText: "\$ ",
                            ),
                          ),
                        ),
                        if(width > 600)
                          Row(children: [
                            const SizedBox(width: 90,),
                            DropdownButton(
                                dropdownColor: Theme
                                    .of(context)
                                    .colorScheme
                                    .primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                                items: [
                                  for(final element in Category.values)
                                    DropdownMenuItem(
                                      value: element.name,
                                      child: Text(element.name.toLowerCase(),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.normal),)
                                      ,),
                                ],
                                value: dropdownitem,
                                onChanged: (String? element) {
                                  if (element == null) {
                                    return;
                                  }
                                  setState(() {
                                    dropdownitem = element;
                                  });
                                }),
                          ],),

                        Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(datepick),
                                IconButton(onPressed: currentDatePicker,
                                  icon: const Icon(Icons.calendar_month),),
                              ],
                            )
                        ),
                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [

                        if(width < 600)
                          DropdownButton(
                              dropdownColor: Theme
                                  .of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                              items: [
                                for(final element in Category.values)
                                  DropdownMenuItem(
                                    value: element.name,
                                    child: Text(element.name.toLowerCase(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.normal),)
                                    ,),
                              ],
                              value: dropdownitem,
                              onChanged: (String? element) {
                                if (element == null) {
                                  return;
                                }
                                setState(() {
                                  dropdownitem = element;
                                });
                              }),
                        const Spacer(),
                        TextButton(onPressed: () {
                          Navigator.pop(context);
                        }, child: const Text("cancel"),),
                        const SizedBox(width: 10,),
                        ElevatedButton(onPressed: saveItem,
                          child: const Text('save Expense',),),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}