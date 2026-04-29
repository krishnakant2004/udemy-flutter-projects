import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:navigation/provider/favorate_meal_provider.dart';
import '../models/meals.dart';

class MealItemScreen extends ConsumerWidget {
  const MealItemScreen({super.key, required this.meal});
  final Meal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faoratemeal = ref.watch(favorateMealProvider);
    final bool isFaorate = faoratemeal.contains(meal) ? true : false;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          meal.title,
          style: Theme.of(context)
              .textTheme
              .titleLarge!
              .copyWith(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              final val = ref
                  .read(favorateMealProvider.notifier)
                  .ontogglefavoratemealicon(meal);
              ScaffoldMessenger.of(context).clearSnackBars();
              val
                  ? ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("item removed from faorate."),
                        duration: const Duration(
                          seconds: 1,
                        ),
                      ),
                    )
                  : ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("item added to faorate"),
                        duration:  Duration(
                          seconds: 1,
                        ),
                      ),
                    );
            },
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                isFaorate ? Icons.star : Icons.star_border,key:ValueKey(isFaorate),
              ),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.8, end: 1.0).animate(animation),
                  child: child,
                );
              },
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: meal.id,
              child: Image.network(
                meal.imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Text("Ingreients",
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    )),
            const SizedBox(
              height: 8,
            ),
            for (final mealitem in meal.ingredients)
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  mealitem,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style:const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            const SizedBox(
              height: 8,
            ),
            Text(
              "Steps",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(
              height: 8,
            ),
            for (final mealitem in meal.steps)
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
                child: Text(
                  mealitem,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style:const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
