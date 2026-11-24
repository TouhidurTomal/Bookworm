import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../styles/theme.dart';
import 'description_logic.dart';
import 'package:bookworm/ui/screen/home/home_logic.dart';

class DescriptionPage extends StatelessWidget {
  DescriptionPage({super.key});

  final logic = Get.find<DescriptionLogic>();
  final state = Get.find<DescriptionLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'Description',
            style: AppTextStyles.title,
          ),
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
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.colorBackGround,
                AppColors.colorBackGround.withOpacity(0.95),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Book title
                  if (state.bookTitle.value.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        state.bookTitle.value,
                        style: AppTextStyles.title.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 20),
                  
                  // Description
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.description_outlined,
                                  color: AppColors.colorTextPrimary,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Book Description',
                                  style: AppTextStyles.subtitle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              state.description.value.isEmpty 
                                  ? 'No description available for this book.'
                                  : state.description.value,
                              style: AppTextStyles.body.copyWith(
                                height: 1.6,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
} 