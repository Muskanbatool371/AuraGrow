import 'package:flutter/material.dart';
import 'core/routes.dart';
import 'core/theme.dart';

void main() => runApp(const AuraGrowApp());

class AuraGrowApp extends StatelessWidget {
  const AuraGrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AuraGrow',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: Routes.home,
      routes: Routes.all,
    );
  }
}
