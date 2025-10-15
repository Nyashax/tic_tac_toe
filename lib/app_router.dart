//app_router.dart
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/level_screen.dart';
import 'screens/game_screen.dart';
import 'screens/settings_screen.dart';

class AppRouter { //manging app routes
  static const home = '/';
  static const level = '/level';
  static const game = '/game';
  static const settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) { //handiling navigation
    switch (settings.name) {
      case home: return MaterialPageRoute(builder: (_) => const HomeScreen()); //home screen
      case level: return MaterialPageRoute(builder: (_) => const LevelScreen()); //level selection screen
      case game:
        final args = settings.arguments as GameArgs; 
        return MaterialPageRoute(builder: (_) => GameScreen(args: args)); //game screen with selected difficulty
      case AppRouter.settings:
        final backTo = settings.arguments as String?;
        return MaterialPageRoute(builder: (_) => SettingsScreen(backToRoute: backTo)); //settings screen with optional back route
      default: return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
