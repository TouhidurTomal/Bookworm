import 'package:get/get.dart';
import 'bookmarks_state.dart';
import '../home/home_logic.dart';
import '../home/home_state.dart';

class BookmarksLogic extends GetxController {
  final BookmarksState state = BookmarksState();

  @override
  void onInit() {
    super.onInit();
    // Get bookmarks from HomeLogic
    final homeLogic = Get.find<HomeLogic>();
    state.bookmarks.assignAll(homeLogic.state.bookmarks);
    ever(homeLogic.state.bookmarks, (List<BookItem> value) {
      state.bookmarks.assignAll(value);
    });
  }

  void toggleBookmark(BookItem book) {
    final homeLogic = Get.find<HomeLogic>();
    homeLogic.toggleBookmark(book);
  }
} 