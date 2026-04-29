import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const UniLoopApp());
}

class UniLoopApp extends StatelessWidget {
  const UniLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uni-Loop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, background: Colors.grey[50]),
        useMaterial3: true,
        fontFamily: 'Roboto', // Change to Google Fonts like Poppins if desired
      ),
      home:  SplashScreen(),
    );
  }
}










