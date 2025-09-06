import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class RegisterController extends GetxController {
  final AuthService authService = Get.find();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  Future<void> register() async {
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      Get.snackbar(
        "Registrasi Gagal",
        "Semua field harus diisi.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (!GetUtils.isEmail(emailController.text)) {
      Get.snackbar(
        "Registrasi Gagal",
        "Format email tidak valid.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        "Registrasi Gagal",
        "Password dan Konfirmasi Password tidak cocok.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isLoading.value = true;
    final result = await authService.register(
      emailController.text,
      passwordController.text,
    );
    isLoading.value = false;

    switch (result) {
      case RegisterResult.success:
        Get.toNamed(Routes.emailVerification, arguments: emailController.text);
        break;
      case RegisterResult.emailAlreadyInUse:
        Get.snackbar(
          "Registrasi Gagal",
          "Email sudah terdaftar. Gunakan email lain.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
      case RegisterResult.weakPassword:
        Get.snackbar(
          "Registrasi Gagal",
          "Password terlalu lemah. Gunakan minimal 6 karakter.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
      case RegisterResult.unknownError:
        Get.snackbar(
          "Registrasi Gagal",
          "Terjadi kesalahan yang tidak diketahui.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
    }
  }
}