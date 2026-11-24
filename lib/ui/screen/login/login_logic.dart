import 'package:get/get.dart';
import 'login_state.dart';

class LoginLogic extends GetxController {
  final LoginState state = LoginState();

  void togglePasswordVisibility() {
    state.isPasswordHidden.value = !state.isPasswordHidden.value;
  }

  bool get isLoginEnabled =>
      state.phone.value.trim().isNotEmpty && state.password.value.trim().isNotEmpty;
} 