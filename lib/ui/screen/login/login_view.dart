import 'package:bookworm/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_logic.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final logic = Get.find<LoginLogic>();
  final state = Get.find<LoginLogic>().state;

  static const colorButtonPrimary = Color(0xFFFC2861);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoginEnabled = logic.isLoginEnabled;
      return Scaffold(
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusScope.of(context).unfocus(),
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 32),
                    // Logo
                    Image.asset(
                      'assets/bookworm.png',
                      width: 64,
                      height: 64,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 32),
                    // Title
                    Text(
                      'Login to your account',
                      style: AppTextStyles.title.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.colorTextPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    // Email field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Username', style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'Username',
                        hintStyle: TextStyle(
                          color: AppColors.colorTextSecondary,
                          fontSize: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                      ),
                      style: AppTextStyles.body.copyWith(fontSize: 16),
                      onChanged: (val) => state.phone.value = val,
                    ),
                    const SizedBox(height: 20),
                    // Password field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Password', style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(height: 8),
                    Obx(() => TextField(
                          obscureText: state.isPasswordHidden.value,
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            hintStyle: TextStyle(
                              color: AppColors.colorTextSecondary,
                              fontSize: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.grey[100],
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                            suffixIcon: IconButton(
                              icon: Icon(
                                state.isPasswordHidden.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey,
                              ),
                              onPressed: logic.togglePasswordVisibility,
                            ),
                          ),
                          style: AppTextStyles.body.copyWith(fontSize: 16, letterSpacing: 1.2),
                          onChanged: (val) => state.password.value = val,
                        )),
                    // Forget Password button
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Forget Password?',
                          style: AppTextStyles.body.copyWith(
                            color: colorButtonPrimary,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Login button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoginEnabled
                            ? () {
                                Get.offAllNamed('/home');
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isLoginEnabled ? colorButtonPrimary : Colors.grey[300],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: isLoginEnabled ? 4 : 0,
                          shadowColor: isLoginEnabled ? colorButtonPrimary.withOpacity(0.3) : Colors.transparent,
                        ),
                        child: Text(
                          'Login',
                          style: AppTextStyles.title.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Or sign in with
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('or ', style: AppTextStyles.body.copyWith(fontSize: 14)),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Login',
                            style: AppTextStyles.body.copyWith(
                              color: colorButtonPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        Text(' with', style: AppTextStyles.body.copyWith(fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Social buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Image.asset('assets/google.png', width: 24, height: 24),
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Image.asset('assets/facebook.png', width: 24, height: 24),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Sign up
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Dont have an account? ',
                          style: AppTextStyles.body.copyWith(fontSize: 14),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Sign up',
                            style: AppTextStyles.body.copyWith(
                              color: colorButtonPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
} 