import 'package:flutter/material.dart';
import '../../styles/theme.dart';

class BookTile extends StatelessWidget {
  final String title;
  final String? author;
  final String? categories;
  final String? publishedDate;
  final String? thumbnail;
  final bool isBookmarked;
  final VoidCallback onBookmarkToggle;
  final VoidCallback onTap;

  const BookTile({
    Key? key,
    required this.title,
    this.author,
    this.categories,
    this.publishedDate,
    this.thumbnail,
    required this.isBookmarked,
    required this.onBookmarkToggle,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.colorFade, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: thumbnail != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  thumbnail!,
                  width: 50,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.book),
                ),
              )
            : const Icon(Icons.book, size: 50),
        title: Text(
          title,
          style: AppTextStyles.subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (author != null) Text(author!, style: AppTextStyles.small),
            if (categories != null)
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Text(categories!, style: AppTextStyles.small.copyWith(color: AppColors.colorFade)),
              ),
            if (publishedDate != null)
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Text(publishedDate!, style: AppTextStyles.small),
              ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(
            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: isBookmarked ? AppColors.colorButtonPrimary : AppColors.colorFade,
            size: 28,
          ),
          onPressed: onBookmarkToggle,
        ),
        onTap: onTap,
      ),
    );
  }
} 