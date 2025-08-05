import 'package:flutter/material.dart';

class AppTheme {
  static const Color darkColor = Color(0xff05021B);
  static const Color greenColor = Color(0xFF00BF6D);
  static const Color fillColor = Color(0xFFF5FCF9);
  static const Color greyColor = Color(0XFFE5E5E5);
  static Color inactiveColor = const Color(0xff818281);

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: greenColor,
    scaffoldBackgroundColor: fillColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: fillColor,
      foregroundColor: darkColor,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.light(
      primary: greenColor,
      secondary: greenColor,
      surface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: darkColor,
    ),
    iconTheme: const IconThemeData(color: darkColor),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: darkColor),
      bodyMedium: TextStyle(color: darkColor),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: greenColor,
    scaffoldBackgroundColor: darkColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkColor,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.dark(
      primary: greenColor,
      secondary: greenColor,
      surface: Color(0xFF1A1A2E),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Colors.white,
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white),
    ),
  );
}
