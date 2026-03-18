import 'package:flutter/material.dart';
import 'package:udayraj_app/screens/splash_screen.dart';
import 'package:udayraj_app/theme/app_theme.dart';

class UdayrajApp extends StatelessWidget {
  const UdayrajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SalonMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
