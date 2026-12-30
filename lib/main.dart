import 'package:flutter/material.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(
    serverClientId: '774666950662-3f260ts4i83d57s5t1va4h1s8a87e9lp.apps.googleusercontent.com',
  );
  runApp(const AuraGrowApp());
}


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
