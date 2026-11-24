import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../styles/theme.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  const BottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset('assets/home.png', width: 24, height: 24),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/bookmark.png', width: 24, height: 24),
          label: 'Bookmarks',
        ),
      ],
      selectedItemColor: AppColors.colorButtonPrimary,
      unselectedItemColor: AppColors.colorFade,
      onTap: (index) {
        if (index == 0 && currentIndex != 0) {
          Get.offAllNamed('/home');
        } else if (index == 1 && currentIndex != 1) {
          Get.offAllNamed('/bookmarks');
        }
      },
    );
  }
} 