import 'package:flutter/material.dart';
import 'core/app_colors.dart';
//import 'login_view.dart';
import 'features/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hash Plus',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        fontFamily: 'Cairo',
      ),
      home: const HomeScreen(), 
    );
  }
}
