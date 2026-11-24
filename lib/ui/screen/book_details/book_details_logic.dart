import 'package:get/get.dart';
import 'book_details_state.dart';
import '../home/home_state.dart';

class BookDetailsLogic extends GetxController {
  final BookDetailsState state = BookDetailsState();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is BookItem) {
      state.book.value = Get.arguments as BookItem;
    }
  }
} 