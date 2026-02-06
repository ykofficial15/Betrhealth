import 'package:demo_project/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupController extends GetxController {
  final passwordVisible = false.obs;
  final checkBox = false.obs;

  final formKey = GlobalKey<FormState>();
  final checkboxError = ''.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  static const _keyName = 'name';
  static const _keyEmail = 'email';
  static const _keyPassword = 'password';

  void togglePasswordVisibility() {
    passwordVisible.value = !passwordVisible.value;
    checkboxError.value = '';
  }

  void toggleCheckbox() {
    checkBox.value = !checkBox.value;
    checkboxError.value = '';
  }

  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    return null;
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

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> signup() async {
    checkboxError.value = '';

    if (!formKey.currentState!.validate()) return;

    if (!checkBox.value) {
      checkboxError.value = 'Please accept terms & conditions';
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_keyName, nameController.text);
    await prefs.setString(_keyEmail, emailController.text);
    await prefs.setString(_keyPassword, passwordController.text);

    Get.snackbar(
      backgroundColor: ColorUtil.white,
      'Success',
      'Account created successfully',
    );

    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
