import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'services/local_storage_service.dart';

// Screens
import 'screens/splash/splash_screen.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/settings/settings_screen.dart';

// Games
import 'games/tic_tac_toe/tic_tac_toe_screen.dart';
import 'games/snake/snake_screen.dart';
import 'games/game_2048/game_2048_screen.dart';
import 'games/memory/memory_screen.dart';
import 'games/quiz/quiz_screen.dart';

// Very simple global state for Theme
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  
  themeNotifier.value = LocalStorageService.getDarkMode() ? ThemeMode.dark : ThemeMode.light;

  runApp(const PlayverseApp());
}

class PlayverseApp extends StatelessWidget {
  const PlayverseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: 'PLAYVERSE',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashScreen(),
            '/auth': (context) => const AuthScreen(),
            '/home': (context) => const HomeScreen(),
            '/profile': (context) => const ProfileScreen(),
            '/settings': (context) => const SettingsScreen(),
            '/game/tic_tac_toe': (context) => const TicTacToeScreen(),
            '/game/snake': (context) => const SnakeScreen(),
            '/game/2048': (context) => const Game2048Screen(),
            '/game/memory': (context) => const MemoryScreen(),
            '/game/quiz': (context) => const QuizScreen(),
          },
        );
      },
    );
  }
}
