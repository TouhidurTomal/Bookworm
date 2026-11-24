import 'package:get/get.dart';
import 'description_logic.dart';

class DescriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DescriptionLogic());
  }
} 