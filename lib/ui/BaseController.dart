import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../styles/theme.dart';

abstract class BaseController extends GetxController {
  void showSnackbar({String? title, String? message, Color backgroundColor = AppColors.colorErrorRegular}) {
    Get.snackbar(
      title ?? "Error",
      message ?? "Something went wrong",
      borderRadius: 8,
      snackPosition: SnackPosition.TOP,
      colorText: AppColors.white,
      backgroundColor: backgroundColor,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds:1),
    );
  }

  void keyboardHide() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void showDialogBox(String title, String body, {required VoidCallback onConfirm, required VoidCallback onCancel}) {
    Get.defaultDialog(
      title: title,
      titlePadding: const EdgeInsets.only(top: 15),
      titleStyle: AppTextStyles.title,
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          body,
          style: AppTextStyles.body,
        ),
      ),
      confirm: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: GestureDetector(
          onTap: onConfirm,
          child: Container(
            height: 36,
            width: 80,
            decoration: BoxDecoration(
              color: AppColors.colorButtonPrimary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                "Ok",
                style: AppTextStyles.button,
              ),
            ),
          ),
        ),
      ),
      cancel: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: GestureDetector(
          onTap: onCancel,
          child: Container(
            height: 36,
            width: 80,
            decoration: BoxDecoration(
              color: AppColors.colorFade,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                "Back",
                style: AppTextStyles.button.copyWith(color: AppColors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
