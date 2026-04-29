import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

import '../models/meals.dart';
import 'meal_item_trait.dart';

class MealItem extends StatelessWidget {
  const MealItem({super.key, required this.meal, required this.onselect});

  final Meal meal;
  final void Function(Meal) onselect;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 8),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.yellow.shade300,
          onTap: () {
            onselect(meal);
          },
          child: Stack(
            children: [
              Hero(
                tag: meal.id,
                child: FadeInImage(
                  placeholder: MemoryImage(kTransparentImage),
                  image: NetworkImage(meal.imageUrl),
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  //fadeInDuration: const Duration(seconds: 5,),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: -1,
                child: Container(
                  color: const Color.fromARGB(150, 0, 0, 0),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        meal.title,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Colors.white,
                          fontWeight: FontWeight.w600,
                            fontSize: 18,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow:TextOverflow.ellipsis,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MealItemTrait(
                            icondata: Icons.schedule,
                            text: "${meal.duration} min",
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          MealItemTrait(
                            icondata: Icons.work,
                            text: meal.complexity.name,
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          MealItemTrait(
                            icondata: Icons.attach_money,
                            text: meal.affordability.name,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
