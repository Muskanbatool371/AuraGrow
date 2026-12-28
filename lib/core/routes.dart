import 'package:flutter/material.dart';
import '../modules/communication/screens/communication_screen.dart';
import '../modules/confidence/screens/confidence_screen.dart';
import '../modules/body_language/screens/body_language_screen.dart';
import '../modules/english_fluency/screens/fluency_screen.dart';
import '../modules/auth/screens/login_screen.dart';
import '../modules/progress/screens/progress_screen.dart';
import '../modules/profile/screens/profile_screen.dart';
import '../modules/challenge/screens/challenge_screen.dart';
import '../modules/dashboard/screens/home_screen.dart';

class Routes {
  static const home = '/';
  static const communication = '/communication';
  static const confidence = '/confidence';
  static const bodyLanguage = '/bodyLanguage';
  static const englishFluency = '/englishFluency';
  static const login = '/login';
  static const progress = '/progress';
  static const profile = '/profile';
  static const challenge = '/challenge';

  static final Map<String, WidgetBuilder> all = {
    home: (_) => const HomeScreen(),
    communication: (_) => const CommunicationScreen(),
    confidence: (_) => const ConfidenceScreen(),
    bodyLanguage: (_) => const BodyLanguageScreen(),
    englishFluency: (_) => const FluencyScreen(),
    login: (_) => const LoginScreen(),
    progress: (_) => const ProgressScreen(),
    profile: (_) => const ProfileScreen(),
    challenge: (_) => const ChallengeScreen(),
  };
}
