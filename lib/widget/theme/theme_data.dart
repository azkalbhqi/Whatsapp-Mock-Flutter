import 'package:flutter/material.dart';

class AppTheme {
  // Warna Utama WhatsApp
  static const Color Primary = Color(0xFF004706);
  static const Color Secondary = Color(0xFF20AE00);
  static const Color background = Color(0xFFE5DDD5);
  static const Color BubbleMe = Color(0xFFC9F8C6);
  static const Color BubbleOther = Color(0xFFF0F0F0);


  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Primary,
        primary: Primary,
        secondary: Secondary,
      ),
      scaffoldBackgroundColor: const Color(0xFFF0F0F0),

      // Styling AppBar secara Global
      appBarTheme: const AppBarTheme(
        backgroundColor: Primary,
        foregroundColor: Colors.white,
        elevation: 2,
        titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white
        ),
      ),

      // Styling TextField (Search Bar & Chat Input) secara Global
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: Colors.grey),
      ),

      // Styling FloatingActionButton
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Secondary,
        foregroundColor: Colors.white,
        shape: CircleBorder(),
      ),

      // Styling List Item (Contact List)
      listTileTheme: const ListTileThemeData(
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        subtitleTextStyle: TextStyle(color: Colors.grey),
      ),
    );
  }
}