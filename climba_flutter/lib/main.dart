// we're going to learn about how to get the GPS location of the phone,be it iOS or Android.
//We're going to learn how we can network and make API calls to grab a live data from the Internet.
//And we're also going to learn about futures and asynchronous Dart programming.


import 'package:flutter/material.dart';

import 'screens/loading_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: LoadingScreen(),
    );
  }
}
