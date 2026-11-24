import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../styles/theme.dart';
import '../../widget/bottom_nav_bar.dart';
import '../book_details/book_details_view.dart';
import '../book_details/book_details_binding.dart';
import 'bookmarks_logic.dart';
import '../home/home_logic.dart';
import '../../widget/animated_list_wrapper.dart';
import '../../widget/book_tile.dart';

class BookmarksPage extends StatelessWidget {
  BookmarksPage({super.key});

  final logic = Get.find<BookmarksLogic>();
  final state = Get.find<BookmarksLogic>().state;
  final homeLogic = Get.find<HomeLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bookmarks', style: AppTextStyles.title),
        centerTitle: true,
        backgroundColor: AppColors.colorBackGround,
        foregroundColor: AppColors.colorTextPrimary,
        elevation: 0,
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 20),
            icon: Image.asset('assets/logout.png', width: 24, height: 24),
            tooltip: 'Logout',
            onPressed: () {
              homeLogic.logout();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (state.bookmarks.isEmpty) {
          return Center(child: Text('No bookmarks yet.', style: AppTextStyles.body));
        }
        return AnimatedListWrapper(
          itemCount: state.bookmarks.length,
          itemBuilder: (context, index) {
            final book = state.bookmarks[index];
            final author = ((book.rawData['volumeInfo']?['authors'] as List?)?.join(', ')) ?? 'Unknown Author';
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: BookTile(
                title: book.title,
                author: author,
                publishedDate: book.publishedDate,
                thumbnail: book.thumbnail,
                isBookmarked: homeLogic.isBookmarked(book),
                onBookmarkToggle: () => logic.toggleBookmark(book),
                onTap: () {
                  Get.to(() => BookDetailsPage(),
                    binding: BookDetailsBinding(),
                    arguments: book,
                    transition: Transition.rightToLeft,
                    duration: Duration(milliseconds: 400),
                  );
                },
              ),
            );
          },
        );
      }),
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }
} 