import 'package:flutter/material.dart';
import 'ui/get_started.dart';
import 'theme/app_theme.dart';
import 'ui/home_Screen.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),

    );
  }
}