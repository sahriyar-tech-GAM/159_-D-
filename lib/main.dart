import 'package:flutter/material.dart';
import 'package:front_page/welcomescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7B5EA7)),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const WelcomeScreen(),
    );
  }
}
