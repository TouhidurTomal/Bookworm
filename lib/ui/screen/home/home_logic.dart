import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:flutter/material.dart';

import '../../BaseController.dart';
import 'home_state.dart';
import '../../../api/books_api_helper.dart';
import '../../../DB_helper/bookmark_db_helper.dart';

class HomeLogic extends BaseController {
  final HomeState state = HomeState();
  final int pageSize = 15;
  final BooksApiHelper _apiHelper = BooksApiHelper();
  final BookmarkDbHelper _dbHelper = BookmarkDbHelper();

  final List<String> availableCategories = <String>[
    'Art',
    'Biography',
    'Computers',
    'Fiction',
    'Health',
    'History',
    'Juvenile',
    'Literary',
    'Mathematics',
    'Medical',
    'Music',
    'Performing Arts',
    'Philosophy',
    'Poetry',
    'Political Science',
    'Psychology',
    'Religion',
    'Science',
    'Social Science',
    'Sports',
    'Technology',
    'Travel',
  ];
  var selectedCategory = ''.obs;
  var searchQuery = ''.obs;
  final searchController = TextEditingController();
  var isSearchActive = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadBookmarks();
    fetchBooks(); // Always fetch all books on start
    state.scrollController.addListener(_scrollListener);
  }

  Future<void> _loadBookmarks() async {
    final bookmarks = await _dbHelper.getBookmarks();
    state.bookmarks.assignAll(bookmarks);
  }

  void fetchBooks({bool refresh = false, String? category}) async {
    if (state.isLoading.value) return;
    if (!state.hasMore.value && !refresh) return;
    state.isLoading.value = true;
    state.isError.value = false;
    if (refresh) {
      state.page.value = 0;
      state.books.clear();
      state.hasMore.value = true;
    }
    try {
      final items = await _apiHelper.fetchBooks(
        page: state.page.value,
        pageSize: pageSize,
        category: category ?? selectedCategory.value,
        query: searchQuery.value,
      );
      if (items.isEmpty) {
        state.hasMore.value = false;
      } else {
        final newBooks = items.map((item) {
          final volumeInfo = item['volumeInfo'] ?? {};
          return BookItem(
            id: item['id'] ?? '',
            title: volumeInfo['title'] ?? 'No Title',
            publishedDate: volumeInfo['publishedDate'],
            thumbnail: (volumeInfo['imageLinks'] != null) ? volumeInfo['imageLinks']['thumbnail'] : null,
            rawData: item,
          );
        }).toList();
        state.books.addAll(newBooks.cast<BookItem>());
        state.page.value++;
      }
    } catch (e) {
      state.isError.value = true;
      state.errorMessage.value = 'Error: $e';
    } finally {
      state.isLoading.value = false;
    }
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
    searchController.text = query;
    if (query.isEmpty) {
      fetchBooks(refresh: true);
    } else {
      fetchBooks(refresh: true);
    }
  }

  void clearSearch(BuildContext context) {
    searchQuery.value = '';
    searchController.clear();
    FocusScope.of(context).unfocus();
    fetchBooks(refresh: true);
  }

  void _scrollListener() {
    if (state.scrollController.position.pixels >= state.scrollController.position.maxScrollExtent - 200 && !state.isLoading.value) {
      fetchBooks();
    }
  }

  void refreshBooks({BuildContext? context}) {
    searchQuery.value = '';
    searchController.clear();
    selectedCategory.value = '';
    if (context != null) {
      FocusScope.of(context).unfocus();
    }
    fetchBooks(refresh: true, category: null);
  }

  void toggleBookmark(BookItem book) async {
    if (state.bookmarks.any((b) => b.id == book.id)) {
      state.bookmarks.removeWhere((b) => b.id == book.id);
      await _dbHelper.deleteBookmark(book.id);
      showBookmarkRemovedSnackbar();
    } else {
      state.bookmarks.add(book);
      await _dbHelper.insertBookmark(book);
      showBookmarkAddedSnackbar();
    }
  }

  bool isBookmarked(BookItem book) {
    return state.bookmarks.any((b) => b.id == book.id);
  }

  void logout() {
    showSnackbar(title: 'Logged out', message: 'You are logged out.');
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.offAllNamed('/login');
    });
  }

  void showBookmarkAddedSnackbar() {
    showSnackbar(title: 'Bookmark', message: 'Bookmark added.');
  }

  void showBookmarkRemovedSnackbar() {
    showSnackbar(title: 'Bookmark', message: 'Bookmark removed.');
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

