import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../BaseStates.dart';

class BookItem {
  final String id;
  final String title;
  final String? publishedDate;
  final String? thumbnail;
  final Map<String, dynamic> rawData;

  BookItem({
    required this.id,
    required this.title,
    this.publishedDate,
    this.thumbnail,
    required this.rawData,
  });
}

class HomeState extends BaseState {
  final scrollController = ScrollController();
  var books = <BookItem>[].obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;
  var page = 0.obs;
  var hasMore = true.obs;
  var bookmarks = <BookItem>[].obs;
}
