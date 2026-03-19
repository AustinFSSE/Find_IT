import 'package:find_it_full_app/pages/login.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const eggshell = Color(0xFFF4F1E8);
  static const gold = Color(0xFFD4AF37);
  static const goldShadow = Color(0xFFB8960C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: eggshell,
        colorScheme: const ColorScheme.light(
          primary: gold,
          secondary: gold,
          surface: eggshell,
          onPrimary: eggshell,
          onSurface: gold,
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: eggshell,
          labelStyle: const TextStyle(color: gold),
          prefixIconColor: gold,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: gold, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: gold, width: 2.0),
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: eggshell,
            shadowColor: goldShadow,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: gold,
            side: const BorderSide(color: gold, width: 1.5),
          ),
        ),

        iconTheme: const IconThemeData(color: gold),
        dividerTheme: const DividerThemeData(color: gold),
      ),
      home: const LoginPage(),
    );
  }
}
