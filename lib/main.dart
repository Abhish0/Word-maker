import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() => runApp(WordGridGameApp());

class WordGridGameApp extends StatelessWidget {
  const WordGridGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Word Grid Game',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
