import 'package:flutter/material.dart';

class MealItemTrait extends StatelessWidget {
  const MealItemTrait({super.key,required this.text,required this.icondata});

  final IconData icondata;
  final String text;
  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Icon(icondata,size: 17,),
        const SizedBox(width: 6,),
        Text(text,style:const TextStyle(color: Colors.white,fontSize: 16),),
      ],
    );
  }
}
