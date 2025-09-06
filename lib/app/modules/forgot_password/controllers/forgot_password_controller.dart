import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  final AuthService _authService = Get.find();
  final TextEditingController emailController = TextEditingController();
  final isLoading = false.obs;

  Future<void> sendResetLink() async {
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isLoading.value = true;
    // We don't need to check the result. For security reasons, we always
    // act as if the email was sent, even if the user does not exist.
    await _authService.sendPasswordResetEmail(emailController.text);
    isLoading.value = false;

    Get.toNamed(Routes.forgotPasswordSuccess);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
