import 'package:flutter/material.dart';

interface class AppTheme {
  static ThemeData lightTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2196F3),
        primary: const Color(0xFF1E88E5),
        secondaryFixed: const Color(0xFFD0EAFC),
        secondary: Colors.cyan,
        surface: Colors.white,
      ),
    appBarTheme: AppBarTheme(
      foregroundColor: Colors.white,
      titleSpacing: 8,
      backgroundColor: const Color(0xFF2196F3),

      titleTextStyle: TextStyle(fontSize: 20)
    ),


    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(

        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(),
        minimumSize: Size(double.infinity,60),
      )
    )
  );
}