import 'package:flutter/material.dart';
const brown = Color(0xFF2F4437);
const cream = Color(0xFFFCFBF0);
const orange = Color(0xFF3A5043);
const grow = Color(0xFFE8C468);
const mint = Color(0xFFDAEADC);
 final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: orange)
      .copyWith(primary: orange, onPrimary: Colors.white),
  scaffoldBackgroundColor: cream,
  appBarTheme: const AppBarTheme(backgroundColor: brown, foregroundColor: cream),
);
