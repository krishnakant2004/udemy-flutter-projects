import 'package:flutter/material.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key,required this.onselectdraweritem});

  final Function(String str) onselectdraweritem;
  @override
  Widget build(BuildContext context) {

    return Drawer(

      elevation: 12,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
                gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer.withOpacity(0.9),
                Theme.of(context).colorScheme.primaryContainer.withOpacity(0.6),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            )),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  color: Theme.of(context).colorScheme.primary,
                  size: 42,
                ),
                const SizedBox(width: 10,),
                Text(
                  "Cooking Up!",
                  style: TextStyle(color: Theme.of(context).colorScheme.primary,fontSize: 24),
                )
              ],
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.restaurant,
              size: 26,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            contentPadding:const EdgeInsets.symmetric(horizontal: 12,vertical: 4),
            onTap: (){
              onselectdraweritem("Meal");
            },
            title: Text(
              "Meal",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 24,
                  ),
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.settings,
              size: 26,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            contentPadding:const EdgeInsets.symmetric(horizontal: 12,vertical: 4),
            onTap: (){
              onselectdraweritem("Filter");
            },
            title: Text(
              "Filter",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
