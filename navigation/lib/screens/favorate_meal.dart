import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/meals.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:navigation/provider/favorate_meal_provider.dart';
import 'meal.dart';

class FavorateMeal extends ConsumerWidget {
  const FavorateMeal({super.key,required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final favoratemeals=ref.watch(favorateMealProvider);
    if (favoratemeals.isEmpty) {
      return const Center(
        child: Text(
          "Oh No! Card is Empty\n add Some item",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54,fontSize: 24),
        ),
      );
    }
    return GestureDetector(
      onHorizontalDragStart: (details){
        if(details.globalPosition.dx<200){
          scaffoldKey.currentState?.openDrawer();
        }
      },
      child: MealScreen(
        meallist: favoratemeals,
      ),
    );
  }
}
