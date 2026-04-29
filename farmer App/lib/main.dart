import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:farmerdost/screens/entry_app/entry.dart';
import 'package:farmerdost/screens/tab_screen.dart';
import 'package:farmerdost/theme/app_theme.dart';
//import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';

 ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme:const AppBarTheme(
    backgroundColor: Color(0xFFE0F2F1), // Light teal background
    iconTheme: IconThemeData(color: Colors.black87),
    titleTextStyle: TextStyle(
      color: Colors.black87,
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
  ),
  cardTheme: CardTheme(
    color: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
  ),
  textTheme:const TextTheme(
    bodyMedium: TextStyle(color: Colors.black87),
    headlineSmall: TextStyle(color: Colors.black, fontSize: 20.0, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(color: Colors.black87),
    labelSmall: TextStyle(color: Colors.black54),
    labelLarge: TextStyle(color: Colors.black),
    bodySmall: TextStyle(color: Colors.black),
  ),
  buttonTheme: ButtonThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6.0),
      ),
      padding:const  EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
    ),
  ),
  iconTheme:const IconThemeData(color: Colors.black87),
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,  //for background color
    fillColor: Color(0xFFF1F1F1),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.teal),
      borderRadius: BorderRadius.all(Radius.circular(8.0)),
    ),
    labelStyle: TextStyle(color: Colors.black87),
    hintStyle: TextStyle(color: Colors.black54),
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: Colors.black,
    contentTextStyle:const TextStyle(color: Colors.white),
    actionTextColor: Colors.white70,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
  ),
);


ThemeData darkTheme = ThemeData(
  fontFamily: "Plus Jakarta",
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor:const Color(0xFF121212),
  appBarTheme:const AppBarTheme(
    backgroundColor: Color(0xFF1F1F1F),
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
    ),
  ),
  cardTheme: CardTheme(
    color:const Color(0xFF1E1E1E),
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
  ),
  textTheme:const TextTheme(
    bodyMedium: TextStyle(color: Colors.white70),
    headlineSmall: TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(color: Colors.white70),
    labelSmall: TextStyle(color: Colors.white54),
    labelLarge: TextStyle(color: Colors.white),
  ),
  buttonTheme: ButtonThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6.0),
      ),
      padding:const  EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
    ),
  ),
  iconTheme:const IconThemeData(color: Colors.white70),
  inputDecorationTheme:const InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF2A2A2A),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.tealAccent),
      borderRadius: BorderRadius.all(Radius.circular(8.0)),
    ),
    labelStyle: TextStyle(color: Colors.white70),
    hintStyle: TextStyle(color: Colors.white60),
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor:const Color(0xFF333333),
    contentTextStyle:const TextStyle(color: Colors.white70),
    actionTextColor: Colors.tealAccent,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
  ),
);


void main()  {
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}

class App extends StatefulWidget {
  const App({super.key});



  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {

  ThemeMode _themeMode=ThemeMode.light;
  void _toggleTheme(bool value){
    setState(() {
      _themeMode=value==true?ThemeMode.dark:ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(context),
      darkTheme: darkTheme,
      themeMode:_themeMode ,
      home:  TabScreen(ontoggleTheme: _toggleTheme,)
    );
  }
}

// TabScreen(ontoggleTheme:_toggleTheme ,),