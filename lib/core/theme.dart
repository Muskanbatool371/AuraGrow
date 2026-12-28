import 'package:flutter/material.dart';

const brown = Color(0xFF3F240F);
const cream = Color(0xFFFBF3E6);
const orange = Color(0xFFA25714);

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: orange)
      .copyWith(primary: orange, onPrimary: Colors.white),
  scaffoldBackgroundColor: cream,
  appBarTheme: const AppBarTheme(backgroundColor: brown, foregroundColor: cream),
);
