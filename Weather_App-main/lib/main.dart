import 'package:flutter/material.dart';
import 'views/splash_screen.dart';


void main()
{
  runApp( MaterialApp(
    theme: ThemeData(
      primaryColor: Colors.black,          // Primary color
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.red,          // Defines all shades
      ),),
    title: "Weather",
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  ));
}


