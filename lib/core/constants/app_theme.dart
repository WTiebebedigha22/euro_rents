import 'package:flutter/material.dart';
import 'colors.dart';
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.accentBlue, brightness: Brightness.light, surface: const Color(0xFFF6F7F9)),
    scaffoldBackgroundColor: const Color(0xFFF6F7F9),
    appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: AppColors.black, elevation: 0, centerTitle: false),
    cardTheme: CardThemeData(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
    textTheme: const TextTheme(bodyLarge: TextStyle(color: AppColors.black), bodyMedium: TextStyle(color: AppColors.greyDark)),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: AppColors.black, foregroundColor: Colors.white, minimumSize: const Size(0, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE9EBEF))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE9EBEF))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.accentBlue))),
  );
  static ThemeData darkTheme = ThemeData(useMaterial3: true, brightness: Brightness.dark, colorScheme: ColorScheme.fromSeed(seedColor: AppColors.accentBlue, brightness: Brightness.dark), scaffoldBackgroundColor: const Color(0xFF111318), appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF111318), foregroundColor: Colors.white, elevation: 0));
}
