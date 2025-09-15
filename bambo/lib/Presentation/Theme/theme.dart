import 'package:flutter/material.dart';

class MyThemes {
  static final darkTheme = ThemeData(
    fontFamily: 'Kalameh',
    appBarTheme: const AppBarTheme(color: Color(0XFF04293A)),
    listTileTheme: const ListTileThemeData(
        iconColor: Colors.white, textColor: Colors.white),
    tooltipTheme: const TooltipThemeData(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(66, 247, 247, 247),
            offset: Offset(0, -1),
            blurRadius: 1,
          ),
        ],
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
          letterSpacing: 0, color: Colors.white, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(letterSpacing: 0, color: Colors.white),
      displaySmall: TextStyle(letterSpacing: 0, color: Colors.white),
      headlineMedium: TextStyle(letterSpacing: 0, color: Colors.white),
      headlineSmall: TextStyle(letterSpacing: 0, color: Colors.white),
      titleLarge: TextStyle(letterSpacing: 0, color: Colors.white),
      titleMedium: TextStyle(letterSpacing: 0, color: Colors.white),
      titleSmall: TextStyle(letterSpacing: 0, color: Colors.white),
      bodyLarge: TextStyle(letterSpacing: 0, color: Colors.white),
      bodyMedium: TextStyle(letterSpacing: 0, color: Colors.white),
      bodySmall: TextStyle(letterSpacing: 0, color: Colors.white),
      labelLarge: TextStyle(letterSpacing: 0, color: Colors.white),
      labelSmall: TextStyle(letterSpacing: 0, color: Colors.white),
      headlineLarge: TextStyle(letterSpacing: 0, color: Colors.white),
      labelMedium: TextStyle(letterSpacing: 0, color: Colors.white),
    ),
    dividerColor: Colors.white12,
    unselectedWidgetColor: Colors.white70,
    shadowColor: const Color.fromARGB(255, 255, 255, 255),
    scaffoldBackgroundColor: const Color(0XFF041C32),
    drawerTheme: const DrawerThemeData(backgroundColor: Color(0XFF041C32)),
    secondaryHeaderColor: Colors.white,
    iconTheme: const IconThemeData(color: Colors.white, opacity: 0.8),
    dialogTheme:
        DialogThemeData(backgroundColor: Color(0XFF041C32), elevation: 4),
    canvasColor: const Color(0XFF041C32),
    snackBarTheme: const SnackBarThemeData(
        contentTextStyle: TextStyle(fontFamily: 'Kalameh')),
    //...............
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.white.withOpacity(0.8)),
      floatingLabelStyle: const TextStyle(color: Colors.white),
      helperStyle: const TextStyle(color: Colors.white),
      hintStyle: const TextStyle(color: Colors.white),
      errorStyle: const TextStyle(color: Colors.red),
      enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20)),
      border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white, width: 1.5),
          borderRadius: BorderRadius.circular(20)),
      focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 1.5),
          borderRadius: BorderRadius.circular(20)),
      errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(20)),
      disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
          borderRadius: BorderRadius.circular(20)),
      focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(20)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Color(0XFF041C32),
    ),
  );

  static final lightTheme = ThemeData(
    fontFamily: 'Kalameh',
    listTileTheme: const ListTileThemeData(iconColor: Colors.black),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          letterSpacing: 0, color: Colors.black, fontWeight: FontWeight.bold),
      bodySmall: TextStyle(letterSpacing: 0, color: Colors.black),
      labelSmall: TextStyle(letterSpacing: 0, color: Colors.black38),
      titleSmall: TextStyle(letterSpacing: 0, color: Colors.black),
      displayLarge: TextStyle(letterSpacing: 0, color: Colors.black),
      displayMedium:
          TextStyle(letterSpacing: 0, color: Color.fromRGBO(0, 0, 0, 1)),
      displaySmall: TextStyle(letterSpacing: 0, color: Colors.black),
      headlineLarge: TextStyle(letterSpacing: 0, color: Colors.black),
      headlineMedium: TextStyle(letterSpacing: 0, color: Colors.black),
      headlineSmall: TextStyle(letterSpacing: 0, color: Colors.black),
      labelLarge: TextStyle(letterSpacing: 0, color: Colors.black),
      labelMedium: TextStyle(letterSpacing: 0, color: Colors.black),
      titleMedium: TextStyle(letterSpacing: 0, color: Colors.black),
      bodyLarge: TextStyle(letterSpacing: 0, color: Colors.black),
      bodyMedium: TextStyle(letterSpacing: 0, color: Colors.black),
    ),
    tooltipTheme: TooltipThemeData(
      padding: EdgeInsets.symmetric(horizontal: 10),
      textStyle: TextStyle(fontSize: 12, color: Colors.white),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0XFFEAF2FF),
    ),
    dividerColor: Colors.black12,
    unselectedWidgetColor: Colors.black,
    primaryColorLight: Colors.white,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Color(0XFF02A458),
    colorScheme: const ColorScheme.light(
      primary: Color(0XFF02A458),
      secondary: Color(0XFFC3E7FF),
    ),

    secondaryHeaderColor: Colors.black,
    iconTheme: const IconThemeData(color: Colors.black, opacity: 0.8),
    dialogTheme: DialogThemeData(backgroundColor: Colors.white, elevation: 4),
    snackBarTheme: const SnackBarThemeData(
        contentTextStyle: TextStyle(fontFamily: 'Kalameh')),
    // colorScheme: const ColorScheme.light()

    filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
      backgroundColor: Color(0XFF006FFD),
      disabledBackgroundColor: Colors.black12,
      disabledForegroundColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(vertical: 15),
    )),

    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(12)),
      border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
          borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 1.5, color: Color(0XFF006FFD)),
          borderRadius: BorderRadius.circular(12)),
      errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(12)),
      disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black12, width: 1.5),
          borderRadius: BorderRadius.circular(12)),
      focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(50),
        ),
      ),
    ),
  );
}
