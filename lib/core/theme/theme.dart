import 'package:flutter/material.dart';
import 'package:memo_chat/core/theme/colors.dart';
import 'package:memo_chat/core/theme/style.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: ColorsManger.primaryColor, // WhatsApp primary color
    scaffoldBackgroundColor: ColorsManger.backgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManger.primaryColor, // WhatsApp app bar color
      foregroundColor: ColorsManger.onPrimaryColor, // App bar text/icon color
      titleTextStyle: FontStylesManger.appBarFont24, // App bar font style
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ColorsManger.secondaryColor, // WhatsApp FAB color
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorsManger.surfaceColor,
      selectedItemColor: ColorsManger.primaryColor,
      unselectedItemColor: Colors.grey,
    ),
    iconTheme: const IconThemeData(
      color: ColorsManger.onBackgroundColor,
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
      primary: ColorsManger.primaryColor,
      onPrimary: ColorsManger.onPrimaryColor,
      surface: ColorsManger.surfaceColor,
      error: ColorsManger.errorColor,
      onError: ColorsManger.onErrorColor,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: ColorsManger.primaryColorDark, // WhatsApp dark primary color
    scaffoldBackgroundColor: ColorsManger.onSurfaceColor,
    appBarTheme: AppBarTheme(
      backgroundColor:
          ColorsManger.primaryColorDark, // WhatsApp dark app bar color
      foregroundColor: ColorsManger.onPrimaryColor, // App bar text/icon color
      titleTextStyle: FontStylesManger.appBarFont24, // App bar font style
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ColorsManger.secondaryColorDark, // WhatsApp FAB color
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: ColorsManger.primaryColorDark,
      selectedItemColor: ColorsManger.primaryColor,
      unselectedItemColor: Colors.grey,
    ),
    iconTheme: const IconThemeData(
      color: ColorsManger.onPrimaryColor,
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
      primary: ColorsManger.primaryColorDark,
      onPrimary: ColorsManger.onPrimaryColor,
      surface: ColorsManger.surfaceColor,
      error: ColorsManger.errorColor,
      onError: ColorsManger.onErrorColor,
    ),
  );
}
