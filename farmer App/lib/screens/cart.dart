import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:const Text("My Cart"),
      actions: [
        IconButton(onPressed: (){}, icon:const FaIcon(FontAwesomeIcons.facebookMessenger) ,),
      ],),
      body:const Center(child: Text("cart"),),
    );
  }
}
