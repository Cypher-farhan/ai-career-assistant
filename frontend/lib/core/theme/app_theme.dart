import 'package:flutter/material.dart';
class AppTheme {
  static const primaryColor = Color(0xFF635BFF);
  static const backgroundColor = Color(0xFFF6F7FB);
  static ThemeData get lightTheme => ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: primaryColor), scaffoldBackgroundColor: backgroundColor, appBarTheme: const AppBarTheme(backgroundColor: backgroundColor), filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: primaryColor, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 54))));
}
