import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../styles/theme.dart';
import '../../widget/Shimmer.dart';
import '../../widget/bottom_nav_bar.dart';
import 'home_logic.dart';
import '../book_details/book_details_binding.dart';
import '../book_details/book_details_view.dart';
import '../../widget/book_tile.dart';

class HomeComponent extends StatelessWidget {
  HomeComponent({super.key});

  final logic = Get.find<HomeLogic>();
  final state = Get.find<HomeLogic>().state;
  final FocusNode searchFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        searchFocusNode.unfocus();
        logic.isSearchActive.value = false;
        return true;
      },
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text('Bookworm', style: AppTextStyles.title),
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
                  logic.logout();
                },
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Obx(() {
                        return GestureDetector(
                          onTap: () {
                            logic.isSearchActive.value = true;
                            searchFocusNode.requestFocus();
                          },
                          child: AbsorbPointer(
                            absorbing: !logic.isSearchActive.value,
                            child: TextField(
                              controller: logic.searchController,
                              focusNode: searchFocusNode,
                              readOnly: !logic.isSearchActive.value,
                              decoration: InputDecoration(
                                hintText: 'Search books',
                                prefixIcon: Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.colorFade),
                                ),
                                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                                suffixIcon: logic.searchQuery.value.isNotEmpty
                                    ? IconButton(
                                        icon: Icon(Icons.clear),
                                        onPressed: () {
                                          logic.clearSearch(context);
                                        },
                                      )
                                    : SizedBox.shrink(),
                              ),
                              onEditingComplete: () {
                                logic.isSearchActive.value = false;
                                searchFocusNode.unfocus();
                              },
                              onSubmitted: (_) {
                                logic.isSearchActive.value = false;
                                searchFocusNode.unfocus();
                              },
                              onChanged: (value) {
                                logic.setSearchQuery(value);
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(Icons.filter_list, color: AppColors.colorButtonPrimary),
                      onPressed: () async {
                        final selected = await showModalBottomSheet<String>(
                          context: context,
                          isScrollControlled: false,
                          backgroundColor: AppColors.colorBackGround,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (context) {
                            final categories = ['All', ...logic.availableCategories];
                            return Container(
                              height: MediaQuery.of(context).size.height * 2 / 3,
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text('Select Category', style: AppTextStyles.title),
                                  ),
                                  Expanded(
                                    child: ListView.separated(
                                      itemCount: categories.length,
                                      separatorBuilder: (context, index) => Divider(height: 1, color: AppColors.colorFade),
                                      itemBuilder: (context, index) {
                                        final cat = categories[index];
                                        final isSelected = (cat == 'All' && logic.selectedCategory.value == '') ||
                                            (cat != 'All' && logic.selectedCategory.value == cat);
                                        return ListTile(
                                          title: Text(cat, style: AppTextStyles.body),
                                          trailing: isSelected
                                              ? Icon(Icons.check, color: AppColors.colorButtonPrimary)
                                              : null,
                                          onTap: () {
                                            Navigator.pop(context, cat == 'All' ? '' : cat);
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                        searchFocusNode.unfocus(); // Explicitly unfocus after sheet closes
                        if (selected != null) {
                          logic.selectedCategory.value = selected;
                          logic.fetchBooks(refresh: true, category: selected.isEmpty ? null : selected);
                        }
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (state.isLoading.value && state.books.isEmpty) {
                    return listShimmer();
                  }
                  if (state.isError.value) {
                    return Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(state.errorMessage.value, style: AppTextStyles.error),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.colorButtonPrimary,
                                foregroundColor: AppColors.white,
                              ),
                              onPressed: logic.refreshBooks,
                              child: Text('Retry', style: AppTextStyles.button),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  // Wrap ListView.builder with Obx to react to bookmark changes
                  return RefreshIndicator(
                    onRefresh: () async => logic.refreshBooks(context: context),
                    color: AppColors.colorButtonPrimary,
                    child: ListView.builder(
                      controller: state.scrollController,
                      itemCount: state.books.length + (state.hasMore.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == state.books.length) {
                          // Loading indicator at the bottom
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        final book = state.books[index];
                        final volumeInfo = book.rawData['volumeInfo'] ?? {};
                        final author = (volumeInfo['authors'] as List?)?.join(', ') ?? 'Unknown Author';
                        final categories = (volumeInfo['categories'] as List?)?.join(', ');
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Obx(() => BookTile(
                            title: book.title,
                            author: author,
                            categories: categories,
                            thumbnail: book.thumbnail,
                            isBookmarked: logic.isBookmarked(book),
                            onBookmarkToggle: () => logic.toggleBookmark(book),
                            onTap: () {
                              searchFocusNode.unfocus();
                              logic.isSearchActive.value = false;
                              Get.to(() => BookDetailsPage(),
                                binding: BookDetailsBinding(),
                                arguments: book,
                                transition: Transition.rightToLeft,
                                duration: Duration(milliseconds: 400),
                              );
                            },
                          )),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
          bottomNavigationBar: const BottomNavBar(currentIndex: 0),
        ),
      ),
    );
  }
}



