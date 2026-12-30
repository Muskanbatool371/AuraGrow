import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/routes.dart';
import '../../../core/theme.dart';
import '../../../shared_widgets/app_background.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 6), () {
      if (!mounted) return;
      final user = FirebaseAuth.instance.currentUser;
      Navigator.pushReplacementNamed(
          context, user == null ? Routes.onboarding : Routes.dashboard);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: AppBackground(
          child: Align(
            alignment: const Alignment(0, 0.15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/logo.png', width: width * 0.55),
                const Text.rich(
                  TextSpan(text: 'Aura', children: [
                    TextSpan(text: 'Grow', style: TextStyle(color: grow)),
                  ]),
                  style: TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.w700,
                    color: cream,
                    shadows: [
                      Shadow(color: Color(0x66FCFBF0), blurRadius: 18),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Grow with confidence',
                    style: TextStyle(fontSize: 18, color: mint)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}