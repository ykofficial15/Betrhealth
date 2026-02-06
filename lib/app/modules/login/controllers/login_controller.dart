import 'package:demo_project/app/routes/app_pages.dart';
import 'package:demo_project/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final passwordVisible = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  static const _keyEmail = 'email';
  static const _keyPassword = 'password';
  static const _keyIsLoggedIn = 'isLoggedIn';

  void togglePasswordVisibility() {
    passwordVisible.value = !passwordVisible.value;
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString(_keyEmail);
    final savedPassword = prefs.getString(_keyPassword);

    if (emailController.text == savedEmail &&
        passwordController.text == savedPassword) {
      await prefs.setBool(_keyIsLoggedIn, true);
      Get.offAllNamed(Routes.BOTTOM_NAVIGATION);
    } else {
      Get.snackbar(
        backgroundColor: ColorUtil.white,
        'Login Failed',
        'Invalid email or password',
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
