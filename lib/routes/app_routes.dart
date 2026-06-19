import 'package:flutter/material.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/login': (context) => const LoginScreen(),

    '/signup': (context) => const SignupScreen(),

    '/onboarding': (context) => const OnboardingScreen(),

    '/home': (context) => const HomeScreen(),

    '/profile': (context) => const ProfileScreen(),
  };
}
