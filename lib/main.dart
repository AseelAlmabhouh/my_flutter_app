import 'package:flutter/material.dart';
import 'package:ui_training_app/screens/bn_screens/drawer_screens/faqs/info_screen.dart';
import 'package:ui_training_app/screens/bn_screens/drawer_screens/faqs_screen/faqs_screen.dart';
import 'package:ui_training_app/screens/launch_screen.dart';
import 'package:ui_training_app/screens/login_screen.dart';
import 'package:ui_training_app/screens/main_screen.dart';
import 'package:ui_training_app/screens/on_boarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/launch_screen',
      routes: {
        '/launch_screen': (context) => const LaunchScreeen(),
        '/on_boarding_screen': (context) => const OnBoardingScreen(),
        '/login_screen': (context) => const LoginScreen(),
        '/main_screen' :(context) => const MainScreen(),
        '/faqs_screen': (context) => const FaqsScreen(),
        '/info_screen': (context) => const InfoScreen(),
      },
    );
  }
}


