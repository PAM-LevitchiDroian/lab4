import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/bindings/app_binding.dart';
import 'presentation/theme/app_theme.dart';

void main() {
  runApp(const MedicalApp());
}

class MedicalApp extends StatelessWidget {
  const MedicalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Medical App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Foarte important: Aici injectăm dependențele!
      initialBinding: AppBinding(), 
      home: const HomeScreen(),
    );
  }
}