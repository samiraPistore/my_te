import 'package:brain_tetris/controllers/game_provider.dart';
import 'package:brain_tetris/routes/app_routes.dart';
import 'package:brain_tetris/screens/game_screen.dart';
import 'package:brain_tetris/screens/home_screen.dart';
import 'package:brain_tetris/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    ChangeNotifierProvider(create: (_) => GameProvider(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brain Tetris',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: const Color(0xFFA2DED0),
          secondary: const Color(0xFFAED6F1),
          surface: const Color(0xFFF7F7F7),
          onSurface: const Color(0xFF333333),
        ),
        scaffoldBackgroundColor: const Color(0xFFEDEDED),
      ),
      initialRoute: '/splash',
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
      
        AppRoutes.ranking: (context) => const Placeholder(),
      },
    );
  }
}