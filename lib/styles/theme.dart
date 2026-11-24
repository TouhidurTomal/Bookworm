import 'package:flutter/material.dart';

class AppSize {
  static const double titleTextSize = 20;
  static const double subtitleTextSize = 16;
  static const double bodyTextSize = 14;
  static const double smallTextSize = 12;
  static const double buttonTextSize = 16;
  static const double textWidgetPadding = 16;
  static const double otpFieldHeight = 45;
  static const double bigTextStyle = 24;
}

class AppColors {
  AppColors._privateConstructor();
  static final AppColors _instance = AppColors._privateConstructor();
  static AppColors get instance => _instance;

  static const colorBackGround = Color(0xFFFFFFFF);
  static const colorBackGroundSecondary = Color(0xFF1E1E1E);
  static const colorTextPrimary = Color(0xFF222222);
  static const colorTextSecondary = Color(0xFF666666);
  static const colorSurfaceDimS = Color(0xFFD2D2D2);
  static const colorTextMuted = Color(0xFF555555);
  static const colorBorder = Color(0xFF02BC7D);
  static const colorBorder2 = Color(0xFFF1F1F1);
  static const colorFade = Color(0xFF969696);
  static const colorBottomUnselected = Color(0xFF918F8F);
  static const colorButtonPrimary = Color(0xFFFC2861);
  static const colorContainer = Color(0xFFECECEC);
  static const colorTkText = Color(0xFF598400);
  static const colorInActiveProgress = Color(0xFFD9D9D9);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const colorButtonInActive = Color(0xFFA7A7A7);
  static const shimmerFirstColor = Color(0xFFEDEDED);
  static const shimmerSecondColor = Color(0xFFFAFAFA);
  static const colorBalanceBorder = Color(0xFFFEB2C6);
  static const colorRequestBorder = Color(0xFFFFE6B9);
  static const colorCashInBorder = Color(0xFF47E8E0);
  static const colorRightArrow = Color(0xFF606060);
  static const colorInfo10 = Color(0xFFEFF3FF);
  static const colorInfoRegular = Color(0xFF426DF3);
  static const colorBorderRegular = Color(0xFFE5E5E5);
  static const colorWallet = Color(0xFFFFEAF0);
  static const colorError10 = Color(0xFFFFECEC);
  static const colorErrorDark = Color(0xFF9A3B26);
  static const colorErrorRegular = Color(0xFFF23836);
  static const colorSuccessRegular = Color(0xFF68C81C);
  static const colorNeutral = Color(0xFFD0D5DD);
  static const colorNeutral100 = Color(0xFFE7EAEE);
  static const colorNeutral200 = Color(0xFFC4C8D0);
  static const colorNeutral800 = Color(0xFF191D23);
  static const colorEleventhTextColor = Color(0xFF28C76F);
}

class AppTextStyles {
  static TextStyle get title => TextStyle(
    fontSize: AppSize.titleTextSize,
    fontWeight: FontWeight.bold,
    color: AppColors.colorTextPrimary,
  );

  static TextStyle get subtitle => TextStyle(
    fontSize: AppSize.subtitleTextSize,
    fontWeight: FontWeight.w600,
    color: AppColors.colorTextSecondary,
  );

  static TextStyle get body => TextStyle(
    fontSize: AppSize.bodyTextSize,
    fontWeight: FontWeight.normal,
    color: AppColors.colorTextPrimary,
  );

  static TextStyle get small => TextStyle(
    fontSize: AppSize.smallTextSize,
    fontWeight: FontWeight.normal,
    color: AppColors.colorTextSecondary,
  );

  static TextStyle get button => TextStyle(
    fontSize: AppSize.buttonTextSize,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle get error => TextStyle(
    fontSize: AppSize.bodyTextSize,
    fontWeight: FontWeight.normal,
    color: AppColors.colorErrorRegular,
  );
}

class AppThemeData {
  AppThemeData._privateConstructor();
  static final AppThemeData _instance = AppThemeData._privateConstructor();
  static AppThemeData get instance => _instance;

  static ThemeData appMainThemeData() => ThemeData(
    primaryColor: AppColors.colorBackGround,
    scaffoldBackgroundColor: AppColors.white,
    textTheme: TextTheme(
      titleLarge: AppTextStyles.title,
      titleMedium: AppTextStyles.subtitle,
      bodyLarge: AppTextStyles.body,
      bodyMedium: AppTextStyles.small,
      labelLarge: AppTextStyles.button,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.colorTextPrimary,
      titleTextStyle: AppTextStyles.title,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.colorButtonPrimary),
  );
}