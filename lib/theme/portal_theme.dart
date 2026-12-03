import 'package:flutter/material.dart';

const emerald = Color(0xff064e3b);
const green = Color(0xff059669);
const gold = Color(0xffd4af37);
const light = Color(0xfff8faf9);
const ink = Color(0xff102820);
const deep = Color(0xff081c18);
const warm = Color(0xfff1d58d);
const mint = Color(0xffbfe0d1);
const muted = Color(0xffb5cbc0);
const panel = Color(0xff112e28);
const panelBorder = Color(0xff365249);
const pageGutter = 16.0;

ThemeData portalTheme(bool arabic) {
  final scheme = ColorScheme.fromSeed(
    seedColor: green,
    brightness: Brightness.dark,
    surface: panel,
  ).copyWith(primary: warm, secondary: mint, onSurface: light);
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: deep,
    fontFamily: arabic ? 'Cairo' : 'Plus Jakarta Sans',
    useMaterial3: true,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        height: 1.16,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        height: 1.24,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        height: 1.22,
      ),
      bodyMedium: TextStyle(fontSize: 14, height: 1.45),
      bodySmall: TextStyle(fontSize: 12, height: 1.42),
    ),
    dialogTheme: const DialogThemeData(backgroundColor: Color(0xff15352d)),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: panel,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xff518e7e)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xff518e7e)),
      ),
    ),
  );
}
