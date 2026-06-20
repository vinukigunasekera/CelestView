import 'package:flutter/material.dart';

//Deep Space Palette - NASA inspired
//Primary: #0B3D91 - NASA Deep Blue
//Secondary: #FC3D21 - NASA Red 
//Light bg: #F4F6FB - Soft cool white
//Dark bg: #0A0E1A - Deep space black
//Dark surface: #111827 - Dark navy

class AppTheme {
  //Colour constants used across both light and dark thtmes
  static const Color primary = Color(0xFF0B3D91);    
  static const Color secondary = Color(0xFFFC3D21);  
  static const Color lightBg = Color(0xFFF4F6FB);    
  static const Color darkBg = Color(0xFF0A0E1A);     
  static const Color darkSurface = Color(0xFF111827); 

  //Light theme
  static ThemeData light() {
    return ThemeData(
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: primary,
        onPrimary: Colors.white,
        secondary: secondary,
        onSecondary: Colors.white,
        error: Colors.red,
        onError: Colors.white,
        surface: Colors.white,
        onSurface: primary,
      ),
      scaffoldBackgroundColor: lightBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: Colors.white,
      ),
    );
  }

  //Dark theme
  static ThemeData dark() {
    return ThemeData(
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Colors.white,
        onPrimary: primary,
        secondary: secondary,
        onSecondary: Colors.white,
        error: Colors.redAccent,
        onError: Colors.white,
        surface: darkSurface,
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: darkSurface,
      ),
    );
  }
}