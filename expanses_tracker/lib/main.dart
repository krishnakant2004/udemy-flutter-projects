import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'expanses.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  // ]).then((fn){
    runApp(const MyApp());
  // });

}

final kColorSchemelight = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 95, 63, 171),
);
final kColorSchemedark = ColorScheme.fromSeed(
    seedColor: const Color.fromARGB(255, 5, 99, 125),
    brightness: Brightness.dark
);

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData().copyWith(
        colorScheme: kColorSchemelight,
        appBarTheme: const AppBarTheme().copyWith(
          backgroundColor: kColorSchemelight.primary,
          foregroundColor: kColorSchemelight.primaryContainer,
          elevation: 12,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorSchemelight.primaryContainer,
          ),
        ),
        cardTheme: CardTheme(
          color: kColorSchemelight.primaryContainer,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        ),
        textTheme: ThemeData().textTheme.copyWith(
          titleLarge: TextStyle(
            fontWeight: FontWeight.w600,
            color: kColorSchemelight.onSecondaryContainer,
            fontSize: 24,
          ),
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: kColorSchemedark,
        cardTheme: const CardTheme().copyWith(
          color: kColorSchemedark.secondaryContainer,
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
        appBarTheme: const AppBarTheme().copyWith(
          backgroundColor: kColorSchemelight.primaryContainer,
          foregroundColor: kColorSchemelight.onPrimaryContainer,
          elevation: 12,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorSchemedark.onPrimary,
            foregroundColor: kColorSchemedark.primaryContainer,
          ),
        ),

      ),
      themeMode:ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: const Expanses(),
    );
  }
}