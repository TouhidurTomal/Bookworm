import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding/onboarding_logic.dart';

class OnboardingView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final logic = Get.find<OnboardingLogic>();
    return Scaffold(
      appBar: AppBar(title: Text('Welcome to N coins')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate to Auth
            Get.toNamed('/auth/login');
          },
          child: Text('Get Started'),
        ),
      ),
    );
  }
} 