import 'package:flutter/material.dart';
import 'dart:async';
import 'game_screen.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();

}

class _SplashScreenState  extends State<SplashScreen> {

  @override
  void initState(){

    super.initState();
    Timer(const Duration(seconds: 2),(){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_)=>const GameScreen()),
      );

    });

    
  }

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.indigo,
        body: Center(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const[
              Icon(Icons.grid_view_rounded, size: 80, color: Colors.white),
              SizedBox(height: 20),
              Text(
                "Word Grid Game",
                style: TextStyle(fontSize: 24, color: Colors.white),)
            ],

          ) ,),
      );
  }



}