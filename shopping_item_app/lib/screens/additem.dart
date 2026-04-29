import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shopping_item_app/data/categories.dart';
import '../models/category.dart';
import '../models/grocery_item.dart';

class AddItem extends StatefulWidget {
  const AddItem({super.key});

  @override
  State<AddItem> createState() => _AddItemState();
}

class _AddItemState extends State<AddItem> {
  final _formkey = GlobalKey<FormState>();
  var _enteredname = "";
  var _enteredCount = 1;
  var _selectedcategory = categories[Categories.vegetables];
  bool issaved = false;

  void _saveItem(BuildContext context) async {
    if (_formkey.currentState!.validate()) {
      _formkey.currentState!.save();
      final url = Uri.parse(
          'https://shopping-item-app-57caa-default-rtdb.firebaseio.com/list-item.json');
      setState(() {
        issaved = true;
      });
      Future.delayed(
        const Duration(
          seconds: 2,
        ),
      );
      try {
        final response = await http.post(
          url,
          body: json.encode(
            {
              'name': _enteredname,
              'quantity': _enteredCount,
              'category': _selectedcategory!.category
            },
          ),
        );
        if (response.statusCode == 200) {
          String id = json.decode(response.body)["name"];
          if (context.mounted) {
            Navigator.of(context).pop(
              GroceryItem(
                name: _enteredname,
                quantity: _enteredCount,
                category: _selectedcategory!,
                id: id,
              ),
            );
          }
          return;
        } else {
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to add item: ${response.statusCode}'),
            ),
          );
        }
      } catch (error) {
        print('Error type: ${error.runtimeType}');
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error occurred: $error'),
            duration: const Duration(
              seconds: 2,
            ),
          ),
        );
      }
      setState(() {
        issaved = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget buttonContent = const Text("add item");
    if (issaved) {
      buttonContent = Row(
        children: [
          Transform.scale(
            scaleX: 0.7,
            scaleY: 0.7,
            child: const CircularProgressIndicator(),
          ),
          const Text("saving..."),
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("add new items"),
      ),
      body: Form(
        key: _formkey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextFormField(
                maxLength: 50,
                decoration: const InputDecoration(
                  label: Text("Name"),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value.trim().length <= 1 ||
                      value.trim().length > 50) {
                    return 'Must be between 1 and 50 characters.';
                  }
                  return null;
                },
                onSaved: (value) {
                  _enteredname = value!;
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _enteredCount.toString(),
                      decoration: const InputDecoration(
                        label: Text("Quantity"),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            int.tryParse(value) == null ||
                            int.tryParse(value)! < 1) {
                          return 'must be positive.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _enteredCount = int.parse(value!);
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: DropdownButtonFormField(
                      value: _selectedcategory,
                      items: [
                        for (final category in categories.entries)
                          DropdownMenuItem(
                            value: category.value,
                            child: Row(
                              children: [
                                Container(
                                  color: category.value.color,
                                  height: 12,
                                  width: 12,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(category.value.category),
                              ],
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedcategory = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: issaved
                        ? null
                        : () {
                            _formkey.currentState!.reset();
                          },
                    child: const Text("reset"),
                  ),
                  const SizedBox(
                    width: 7,
                  ),
                  ElevatedButton(
                    onPressed: issaved
                        ? null
                        : () {
                            _saveItem(context);
                          },
                    child: buttonContent,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
