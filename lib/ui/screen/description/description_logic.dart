import 'package:get/get.dart';
import 'description_state.dart';

class DescriptionLogic extends GetxController {
  final DescriptionState state = DescriptionState();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      state.description.value = args['description'] ?? '';
      state.bookTitle.value = args['bookTitle'] ?? '';
    }
  }
} 