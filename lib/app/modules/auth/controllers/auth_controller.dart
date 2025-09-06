import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class AuthController extends GetxController {
  final AuthService authService = Get.find();

  final isLoading = false.obs; // Untuk menunjukkan indikator loading

  @override
  void onReady() {
    super.onReady();
    final arguments = Get.arguments;
    if (arguments != null && arguments['verified'] == true) {
      Get.snackbar(
        "Verifikasi Berhasil",
        "Email Anda telah diverifikasi. Silakan login.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    final result = await authService.login(email, password);
    isLoading.value = false;

    switch (result) {
      case LoginResult.success:
        Get.offAllNamed(Routes.home);
        break;
      case LoginResult.userNotFound:
      case LoginResult.wrongPassword:
        Get.snackbar(
          "Login Gagal",
          "Email atau password salah.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
      case LoginResult.emailNotVerified:
        Get.snackbar(
          "Login Gagal",
          "Email belum diverifikasi. Silakan cek email Anda.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
      case LoginResult.unknownError:
        Get.snackbar(
          "Login Gagal",
          "Terjadi kesalahan yang tidak diketahui.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
    }
  }

  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    final result = await authService.signInWithGoogle();
    isLoading.value = false;

    switch (result) {
      case GoogleSignInResult.success:
        Get.offAllNamed(Routes.home);
        break;
      case GoogleSignInResult.cancelled:
        // Do nothing, user cancelled the flow.
        break;
      case GoogleSignInResult.unknownError:
        Get.snackbar(
          "Google Sign-In Gagal",
          "Terjadi kesalahan saat mencoba masuk dengan Google.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
        break;
    }
  }
}
