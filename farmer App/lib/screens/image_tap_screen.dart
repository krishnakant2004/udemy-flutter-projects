import 'package:flutter/material.dart';


class ImageTapScreen extends StatelessWidget {
  const ImageTapScreen({super.key,required this.imageStr});

  final String imageStr;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("about App"),),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(width: double.infinity,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius:BorderRadius.circular(12),
              ),
              child: ClipRRect(child: Image.asset(imageStr),),
            ),
          ),
          const SizedBox(height: 10,),
          const Text("content"),
        ],
      ),
    );
  }
}
