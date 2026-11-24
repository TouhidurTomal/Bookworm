import 'package:get/get.dart';

class LoginState extends GetxController {
  RxString phone = ''.obs;
  RxString password = ''.obs;
  RxBool isPasswordHidden = true.obs;
} 