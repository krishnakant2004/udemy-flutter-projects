import 'package:flutter/material.dart';
import 'package:navigation/data/dummy_data.dart';

import '../models/category.dart';
import '../models/meals.dart';
import '../widgets/category_grid_items.dart';
import 'meal.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem({super.key, required this.dummymeals,required this.scaffoldKey});
  final List<Meal> dummymeals;
  final GlobalKey<ScaffoldState> scaffoldKey;
  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
      duration: const Duration(
        milliseconds: 300,
      ),
    );

    _animationController.forward();
  }

  void ontapselect(BuildContext context, Category category) {
    final mealitem = widget.dummymeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (cxt) => MealScreen(
          meallist: mealitem,
          title: category.title,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "No Category  There!",
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .copyWith(color: Colors.white),
          ),
        ],
      ),
    );
    if (availableCategories.isNotEmpty) {
      content = AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) => SlideTransition(
          // position:_animationController.drive(
          //   Tween(
          //     begin: const Offset(0.0, 1),
          //     end: const Offset(0, 0),
          //   ),
          // ),
          position: Tween(
            begin: const Offset(0.0, 0.3),
            end: const Offset(0, 0),
          ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut,),),
          child: child,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5,
            ),
            itemCount: availableCategories.length,
            itemBuilder: (context, index) => CategoryWidgedSingleChild(
              scaffoldKey: widget.scaffoldKey,
              category: availableCategories[index],
              ontapselect: () {
                ontapselect(context, availableCategories[index]);
              },
            ),
          ),
        ),
      );
    }
    return content;
  }
}
