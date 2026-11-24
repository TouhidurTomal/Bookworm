import 'package:get/get.dart';
import 'book_details_logic.dart';

class BookDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookDetailsLogic());
  }
} 