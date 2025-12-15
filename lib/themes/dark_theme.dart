import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  textSelectionTheme: TextSelectionThemeData(
    selectionColor: Colors.blue.withOpacity(0.3),
    cursorColor: Colors.blue,
    selectionHandleColor: Colors.blue,
  ),

  datePickerTheme: DatePickerThemeData(
    backgroundColor: Colors.white,
    headerBackgroundColor: Colors.white,
    rangePickerHeaderForegroundColor: Colors.white,
    rangePickerSurfaceTintColor: Colors.white,
    rangePickerBackgroundColor: Colors.white,
    rangeSelectionBackgroundColor: Colors.white,
    rangePickerHeaderHeadlineStyle: TextStyle(color: Colors.black),
    rangePickerHeaderBackgroundColor: Colors.black,

    yearStyle: TextStyle(color: Colors.black),
    yearBackgroundColor: WidgetStateProperty.all(Colors.grey.shade300),
    yearForegroundColor: WidgetStateProperty.all(Colors.black),

    headerForegroundColor: Colors.black,

    dayForegroundColor: MaterialStateProperty.all(Colors.black),
    dayBackgroundColor: MaterialStateProperty.all(Colors.grey.shade300),

    weekdayStyle: TextStyle(color: Colors.black),
  ),

  // Material Button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.grey,
    ),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey.shade900,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),

  scaffoldBackgroundColor: Colors.grey[900],
  colorScheme: ColorScheme(
    brightness: Brightness.dark,
    primary: Colors.grey.shade500,
    onPrimary: Colors.grey.shade500,
    secondary: Colors.grey.shade500,
    onSecondary: Colors.grey.shade500,
    error: Colors.grey.shade500,
    onError: Colors.grey.shade500,
    surface: Colors.grey.shade500,
    onSurface: Colors.grey.shade700,
  ),

  textTheme: TextTheme(
    displayLarge: TextStyle(color: Colors.white),
    displayMedium: TextStyle(color: Colors.white),
    displaySmall: TextStyle(color: Colors.white),
    headlineLarge: TextStyle(color: Colors.white),
    headlineMedium: TextStyle(color: Colors.white),
    headlineSmall: TextStyle(color: Colors.white),
    titleLarge: TextStyle(color: Colors.white),
    titleMedium: TextStyle(color: Colors.white),
    titleSmall: TextStyle(color: Colors.white),
    bodyLarge: TextStyle(color: Colors.white),
    bodyMedium: TextStyle(color: Colors.white),
    bodySmall: TextStyle(color: Colors.white),
    labelLarge: TextStyle(color: Colors.white),
    labelMedium: TextStyle(color: Colors.white),
    labelSmall: TextStyle(color: Colors.white),
  ),
);
