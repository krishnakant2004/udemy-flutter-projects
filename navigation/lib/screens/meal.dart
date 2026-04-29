import 'package:flutter/material.dart';
import 'package:navigation/models/meals.dart';

import '../widgets/meal_item.dart';
import 'meal_item_detail.dart';

class MealScreen extends StatelessWidget {
  const MealScreen({super.key, required this.meallist, this.title});
  final String? title;
  final List<Meal> meallist;

  void onselectmealitem(BuildContext context, Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MealItemScreen(
          meal: meal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool _isempty = meallist.isEmpty;
    if (title == null) {
      return ListView.builder(
        itemCount: meallist.length,
        itemBuilder: (context, index) => MealItem(
          meal: meallist[index],
          onselect: (meal) {
            onselectmealitem(context, meal);
          },
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: _isempty
          ? const Center(
              child: Text(
                "meals not available.",
                style: TextStyle(
                  fontSize: 23,
                  color: Colors.white54,
                ),
              ),
            )
          : ListView.builder(
              itemCount: meallist.length,
              itemBuilder: (context, index) => MealItem(
                meal: meallist[index],
                onselect: (meal) {
                  onselectmealitem(context, meal);
                },
              ),
            ),
    );
  }
}
