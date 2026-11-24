import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'styles/theme.dart';
import 'ui/screen/splash_screen/splash_screen.dart';
import 'ui/screen/splash_screen/splash_screen_binding.dart';
import 'ui/screen/home/home_view.dart';
import 'ui/screen/book_details/book_details_view.dart';
import 'ui/screen/book_details/book_details_binding.dart';
import 'ui/screen/bookmarks/bookmarks_view.dart';
import 'ui/screen/bookmarks/bookmarks_binding.dart';
import 'ui/screen/home/home_binding.dart';
import 'ui/screen/home/home_logic.dart';
import 'ui/screen/description/description_view.dart';
import 'ui/screen/description/description_binding.dart';
import 'ui/screen/login/login_view.dart';
import 'ui/screen/login/login_binding.dart';

void main() {
  Get.put(HomeLogic(), permanent: true);
  runApp(const BookwormApp());
}

class BookwormApp extends StatelessWidget {
  const BookwormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Bookworm',
      debugShowCheckedModeBanner: false,
      theme: AppThemeData.appMainThemeData(),
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => const SplashScreen(),
          binding: SplashScreenBinding(),
        ),
        GetPage(
          name: '/login',
          page: () => LoginPage(),
          binding: LoginBinding(),
          transition: Transition.fadeIn,
          transitionDuration: Duration(milliseconds: 400),
        ),
        GetPage(
          name: '/home',
          page: () => HomeComponent(),
        ),
        GetPage(
          name: '/book_details',
          page: () => BookDetailsPage(),
          binding: BookDetailsBinding(),
        ),
        GetPage(
          name: '/bookmarks',
          page: () => BookmarksPage(),
          binding: BindingsBuilder(() {
            HomeBinding().dependencies();
            BookmarksBinding().dependencies();
          }),
          transition: Transition.fadeIn,
          transitionDuration: Duration(milliseconds: 400),
        ),
        GetPage(
          name: '/description',
          page: () => DescriptionPage(),
          binding: DescriptionBinding(),
          transition: Transition.fadeIn,
          transitionDuration: Duration(milliseconds: 300),
        ),
      ],
    );
  }
}
