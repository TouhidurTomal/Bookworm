import 'package:get/get.dart';
import '../../controllers/onboarding/onboarding_logic.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OnboardingLogic());
  }
} 