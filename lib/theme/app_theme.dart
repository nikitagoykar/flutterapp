
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryOrange=Color(0xFFFF8C00);
  static const Color lightOrange =Color(0xFFFFB74D);
  static const Color white=Colors.white;

  static ThemeData lightTheme =ThemeData(
   primaryColor: primaryOrange,
    scaffoldBackgroundColor: white,
    appBarTheme:  const AppBarTheme(
      backgroundColor: primaryOrange,
      foregroundColor: white,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style:ElevatedButton.styleFrom(backgroundColor: primaryOrange,
      foregroundColor: white,
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: primaryOrange,
      ),
headlineMedium: TextStyle(fontSize: 24,
fontWeight: FontWeight.w600),
      bodyLarge:TextStyle(fontSize: 18,
      ),
    ),
  );
}