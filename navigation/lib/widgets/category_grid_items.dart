import 'package:flutter/material.dart';
import 'package:navigation/models/category.dart';

class CategoryWidgedSingleChild extends StatelessWidget {
  const CategoryWidgedSingleChild({super.key,required this.category,required this.ontapselect,required this.scaffoldKey});

  final GlobalKey<ScaffoldState> scaffoldKey;
  final Category category;
  final void Function() ontapselect;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: (details){
        if (details.globalPosition.dx < 200) {
          print('Drag detected: ${details.globalPosition.dx}');
          scaffoldKey.currentState?.openDrawer();
        }
      },
      child: InkWell(
        onTap: ontapselect,
        splashColor: category.color.withOpacity(1),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient:LinearGradient(
                colors: [
              category.color.withOpacity(0.9),
              category.color.withOpacity(0.65),
            ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          ),
          child: Text(
            category.title,style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white,
          ),
          ),
        ),
      ),
    );
  }
}
