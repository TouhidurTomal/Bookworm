import 'package:flutter/material.dart';
import '../../../styles/theme.dart';
import 'package:get/get.dart';
import 'splash_screen_logic.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure SplashScreenLogic is instantiated so onInit runs
    final _ = Get.find<SplashScreenLogic>();
    return Scaffold(
      backgroundColor: AppColors.colorBackGround,
      body: Center(
        child: Image.asset(
          'assets/bookworm.png',
          width: 100,
          height: 100,
        ),
      ),
    );
  }
} 