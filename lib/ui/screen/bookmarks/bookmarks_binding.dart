import 'package:get/get.dart';
import 'bookmarks_logic.dart';

class BookmarksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookmarksLogic());
  }
} 