import 'package:brain_tetris/routes/app_routes.dart';
import 'package:brain_tetris/screens/game__screen.dart';
import 'package:brain_tetris/screens/home_screen.dart';
import 'package:brain_tetris/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.light(
          primary: Color(0xFFA2DED0),
          secondary: Color(0xFFAED6F1),
          surface: Color(0xFFF7F7F7),
          onSurface: Color(0xFF333333),
        ),
        scaffoldBackgroundColor: Color(0xFFEDEDED),
      ),
      initialRoute: '/splash',
      routes:{
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.home : (context) => HomeScreen(),
        AppRoutes.game : (context) => GameScreen(), 
        AppRoutes.ranking : (context) => Placeholder(),
      }
    );
  }
}
