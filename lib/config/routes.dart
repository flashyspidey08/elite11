import 'package:flutter/material.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String dailyTraining = '/daily-training';
  static const String progress = '/progress';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SizedBox.shrink(),
      login: (context) => const SizedBox.shrink(),
      signup: (context) => const SizedBox.shrink(),
      onboarding: (context) => const SizedBox.shrink(),
      home: (context) => const SizedBox.shrink(),
      dailyTraining: (context) => const SizedBox.shrink(),
      progress: (context) => const SizedBox.shrink(),
      profile: (context) => const SizedBox.shrink(),
    };
  }
}
