import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF07132B);
  static const Color bgPetroleo = Color(0xFF052442); 
  static const Color cardDark = Color(0xFF0A1D3A);
  static const Color pink = Color(0xFFEC579F);
  static const Color purple = Color(0xFF7C3AED);
  static const Color lavender = Color(0xFF9890B6);
  static const Color cyan = Color(0xFF38BDF8);


  static const LinearGradient mainGradient = LinearGradient(
    colors: [pink, purple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [
      Color(0xFF072B49), 
      Color(0xFF071530), 
      Color(0xFF1A1446), 
    ],
    stops: [0.0, 0.55, 1.0],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  static ThemeData get darkTheme => ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF041A30).withOpacity(0.85),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: lavender.withOpacity(0.25)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: lavender.withOpacity(0.25)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: pink, width: 1.5),
          ),
          hintStyle: const TextStyle(color: Color(0xFF9890B6), fontSize: 13),
        ),
      );
}