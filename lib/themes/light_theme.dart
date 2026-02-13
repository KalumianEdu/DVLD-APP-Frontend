import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  // Material Button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.black,
      backgroundColor: Colors.grey,
    ),
  ),

  scaffoldBackgroundColor: Colors.grey[200],
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey.shade200,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(color: Colors.black),
    displayMedium: TextStyle(color: Colors.black),
    displaySmall: TextStyle(color: Colors.black),
    headlineLarge: TextStyle(color: Colors.black),
    headlineMedium: TextStyle(color: Colors.black),
    headlineSmall: TextStyle(color: Colors.black),
    titleLarge: TextStyle(color: Colors.black),
    titleMedium: TextStyle(color: Colors.black),
    titleSmall: TextStyle(color: Colors.black),
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black),
    bodySmall: TextStyle(color: Colors.black),
    labelLarge: TextStyle(color: Colors.black),
    labelMedium: TextStyle(color: Colors.black),
    labelSmall: TextStyle(color: Colors.black),
  ),

  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: Colors.grey.shade500,
    onPrimary: Colors.grey.shade500,
    secondary: Colors.grey.shade500,
    onSecondary: Colors.grey.shade500,
    error: Colors.grey.shade500,
    onError: Colors.grey.shade500,
    surface: Colors.grey.shade400,
    onSurface: Colors.grey.shade600,
  ),
);
