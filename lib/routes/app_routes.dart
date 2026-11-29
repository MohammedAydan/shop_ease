import 'package:flutter/material.dart';
import 'package:shop_ease/screens/main_nav_screen.dart';
import 'package:shop_ease/screens/splash_screen.dart';
import 'package:shop_ease/screens/welcome_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String main = '/main';
  static const String details = '/details';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      welcome: (context) => const WelcomeScreen(),
      main: (context) => const MainNavScreen(),
      // details: (context) => const ProductDetailsScreen(),
    };
  }
}
