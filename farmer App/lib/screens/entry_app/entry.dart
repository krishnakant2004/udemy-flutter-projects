import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:farmerdost/screens/entry_app/signUp.dart';

import 'login.dart';


class EntryPoint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/scaff_img.png',fit: BoxFit.cover,),), // Add the image asset here
         Center(
           child: ClipRRect(
             borderRadius: BorderRadius.circular(20.0),
             child: BackdropFilter(
               filter: ImageFilter.blur(sigmaX: 10,sigmaY: 10),
               child: Container(
                 height: 300,
                 width: 300,
                 decoration: BoxDecoration(
                   borderRadius: const BorderRadius.all(Radius.circular(20),),
                   color: Colors.black.withOpacity(0.1),
                 ),
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     const Text(
                       'Farmer Guard',
                       style: TextStyle(color:Colors.white,fontSize: 24, fontWeight: FontWeight.bold),
                     ),
                     const Padding(
                       padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
                       child: Text(
                         'we are glade to provide all features related to farming',
                         textAlign: TextAlign.center,
                         style: TextStyle(fontSize: 16,color: Colors.white),
                       ),
                     ),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         ElevatedButton(
                           onPressed: () {
                             Navigator.push(
                               context,
                               MaterialPageRoute(builder: (context) => LoginPage()),
                             );
                           },
                           child: const Text('Sign in'),
                         ),
                         const SizedBox(width: 16),
                         ElevatedButton(
                           onPressed: () {
                             Navigator.push(
                               context,
                               MaterialPageRoute(builder: (context) => SignupPage()),
                             );
                           },
                           child: const Text('Register'),
                           style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                         ),
                       ],
                     ),
                   ],
                 ),
               ),
             ),
           ),
         )
        ],
      ),
    );
  }
}
