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
import '../modules/auth/screens/splash_screen.dart';
import '../modules/auth/screens/onboarding_screen.dart';
import '../modules/auth/screens/signup_screen.dart';
import '../modules/auth/screens/forgot_password_screen.dart';
import '../modules/auth/screens/profile_setup_screen.dart';
import '../modules/auth/screens/daily_practice_screen.dart';
import '../modules/auth/screens/baseline_intro_screen.dart';

class Routes {
  static const home = '/';
  static const onboarding = '/onboarding';
  static const signup = '/signup';
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const forgot = '/forgot';
  static const setup = '/setup';
  static const dailyPractice = '/daily-practice';
  static const baselineIntro = '/baseline-intro';
  static const communication = '/communication';
  static const confidence = '/confidence';
  static const bodyLanguage = '/bodyLanguage';
  static const englishFluency = '/englishFluency';
  static const progress = '/progress';
  static const profile = '/profile';
  static const challenge = '/challenge';

  static final Map<String, WidgetBuilder> all = {
    home: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    signup: (_) => const SignupScreen(),
    login: (_) => const LoginScreen(),
    dashboard: (_) => const HomeScreen(),
    forgot: (_) => const ForgotPasswordScreen(),
    setup: (_) => const ProfileSetupScreen(),
    dailyPractice: (_) => const DailyPracticeScreen(),
    baselineIntro: (_) => const BaselineIntroScreen(),
    communication: (_) => const CommunicationScreen(),
    confidence: (_) => const ConfidenceScreen(),
    bodyLanguage: (_) => const BodyLanguageScreen(),
    englishFluency: (_) => const FluencyScreen(),
    progress: (_) => const ProgressScreen(),
    profile: (_) => const ProfileScreen(),
    challenge: (_) => const ChallengeScreen(),
  };
}
