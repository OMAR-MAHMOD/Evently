import 'package:evently/core/theme/appcolors.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Appcolors.purble,
      onPrimary: Appcolors.lightBlue,
      secondary: Appcolors.black,
      onSecondary: Appcolors.lightBlue,
      error: Appcolors.red,
      onError: Appcolors.lightBlue,
      surface: Appcolors.lightBlue,
      onSurface: Appcolors.black,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        foregroundColor: Appcolors.purble,
        side: BorderSide(width: 1, color: Appcolors.purble),
      ),
    ),
    appBarTheme: AppBarTheme(
      color: Colors.transparent,
      foregroundColor: Appcolors.purble,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: Appcolors.gray,
      suffixIconColor: Appcolors.gray,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.gray, width: 1),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.gray, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.red, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.gray, width: 1),
      ),
      hintStyle: TextStyle(fontSize: 14, color: Appcolors.gray),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(color: Appcolors.purble),
      titleMedium: TextStyle(color: Appcolors.purble),
      titleSmall: TextStyle(color: Appcolors.purble),
      bodyLarge: TextStyle(color: Appcolors.gray),
      bodyMedium: TextStyle(color: Appcolors.gray),
      bodySmall: TextStyle(color: Appcolors.gray),
      labelLarge: TextStyle(color: Appcolors.black),
      labelMedium: TextStyle(color: Appcolors.black),
      labelSmall: TextStyle(color: Appcolors.black),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Appcolors.purble,
      onPrimary: Appcolors.darkPurble,
      secondary: Appcolors.offWhite,
      onSecondary: Appcolors.darkPurble,
      error: Appcolors.red,
      onError: Appcolors.lightBlue,
      surface: Appcolors.darkPurble,
      onSurface: Appcolors.offWhite,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        padding: EdgeInsets.all(16),
        textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        foregroundColor: Appcolors.purble,
        side: BorderSide(width: 1, color: Appcolors.purble),
      ),
    ),
    appBarTheme: AppBarTheme(
      color: Colors.transparent,
      foregroundColor: Appcolors.purble,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: Appcolors.offWhite,
      suffixIconColor: Appcolors.offWhite,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.purble, width: 1),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.purble, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.red, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Appcolors.purble, width: 1),
      ),
      hintStyle: TextStyle(fontSize: 14, color: Appcolors.offWhite),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(color: Appcolors.purble),
      titleMedium: TextStyle(color: Appcolors.purble),
      titleSmall: TextStyle(color: Appcolors.purble),
      bodyLarge: TextStyle(color: Appcolors.offWhite),
      bodyMedium: TextStyle(color: Appcolors.offWhite),
      bodySmall: TextStyle(color: Appcolors.offWhite),
      labelLarge: TextStyle(color: Appcolors.offWhite),
      labelMedium: TextStyle(color: Appcolors.offWhite),
      labelSmall: TextStyle(color: Appcolors.offWhite),
    ),
  );
}
