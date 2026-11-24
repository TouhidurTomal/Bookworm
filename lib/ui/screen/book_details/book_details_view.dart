import 'package:bookworm/ui/screen/home/home_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../styles/theme.dart';
import 'book_details_logic.dart';
import 'package:url_launcher/url_launcher.dart';
import '../description/description_view.dart';
import '../description/description_binding.dart';


class BookDetailsPage extends StatelessWidget {
  BookDetailsPage({super.key});

  final logic = Get.find<BookDetailsLogic>();
  final state = Get.find<BookDetailsLogic>().state;

  Widget _buildDetailRow(String label, String? value, {bool isLink = false}) {
    if (value == null || value.isEmpty) return SizedBox.shrink();
    if (isLink) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$label: ', style: AppTextStyles.subtitle),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final uri = Uri.tryParse(value);
                  if (uri != null) {
                    try {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    } catch (e) {
                      Get.snackbar('Error', 'Could not open the link');
                    }
                  }
                },
                child: Text(
                  value,
                  style: AppTextStyles.body.copyWith(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: AppTextStyles.subtitle),
          Expanded(child: Text(value, style: AppTextStyles.body)),
        ],
      ),
    );
  }

  Widget _buildDescriptionRow(String label, String? value, String bookTitle) {
    if (value == null || value.isEmpty) return SizedBox.shrink();
    

    final isLongDescription = value.length > 200;
    final truncatedDescription = isLongDescription 
        ? '${value.substring(0, 200)}...' 
        : value;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: AppTextStyles.subtitle),
          const SizedBox(height: 4),
          Text(truncatedDescription, style: AppTextStyles.body),
          if (isLongDescription) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {
                Get.to(
                  () => DescriptionPage(),
                  arguments: {
                    'description': value,
                    'bookTitle': bookTitle,
                  },
                  binding: DescriptionBinding(),
                );
              },
              child: Text(
                'See more',
                style: AppTextStyles.body.copyWith(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final book = state.book.value;
      if (book == null) {
        return const Scaffold(
          body: Center(child: Text('No book selected.')),
        );
      }
      final volumeInfo = book.rawData['volumeInfo'] ?? {};
      return Scaffold(
        appBar: AppBar(
          title: Text(book.title, style: AppTextStyles.title),
          backgroundColor: AppColors.colorBackGround,
          foregroundColor: AppColors.colorTextPrimary,
          elevation: 0,
          actions: [
            IconButton(
              padding: const EdgeInsets.only(right: 20),
              icon: Image.asset('assets/logout.png', width: 24, height: 24),
              tooltip: 'Logout',
              onPressed: () {
                Get.find<HomeLogic>().logout();
              },
            ),
          ],
        ),
        body: Column(
          children: [
            if (book.thumbnail != null)
              Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 16),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      final volumeInfo = book.rawData['volumeInfo'] ?? {};
                      final imageLinks = volumeInfo['imageLinks'] ?? {};
                      final highQualityUrl = imageLinks['extraLarge'] ?? imageLinks['large'] ?? book.thumbnail!;
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          backgroundColor: Colors.transparent,
                          insetPadding: const EdgeInsets.all(16),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => Navigator.of(context).pop(),
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 20,
                                      offset: Offset(0, 8),
                                    ),
                                  ],
                                ),
                                padding: const EdgeInsets.all(12),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.network(
                                    highQualityUrl,
                                    fit: BoxFit.contain,
                                    width: MediaQuery.of(context).size.width * 0.8,
                                    height: MediaQuery.of(context).size.height * 0.6,
                                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.book, size: 120),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Image.network(
                        book.thumbnail!,
                        width: 160,
                        height: 220,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.book, size: 120),
                      ),
                    ),
                  ),
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Title', book.title),
                    _buildDetailRow('Authors', (volumeInfo['authors'] as List?)?.join(', ')),
                    _buildDetailRow('Publisher', volumeInfo['publisher']),
                    _buildDetailRow('Published Date', book.publishedDate),
                    _buildDescriptionRow('Description', volumeInfo['description'], book.title),
                    _buildDetailRow('Page Count', volumeInfo['pageCount']?.toString()),
                    _buildDetailRow('Categories', (volumeInfo['categories'] as List?)?.join(', ')),
                    _buildDetailRow('Language', volumeInfo['language']),
                    _buildDetailRow('Average Rating', volumeInfo['averageRating']?.toString()),
                    _buildDetailRow('Ratings Count', volumeInfo['ratingsCount']?.toString()),
                    _buildDetailRow('Maturity Rating', volumeInfo['maturityRating']),
                    _buildDetailRow('Preview Link', volumeInfo['previewLink'], isLink: true),
                    _buildDetailRow('Info Link', volumeInfo['infoLink'], isLink: true),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
} 