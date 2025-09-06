import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class EmailVerificationController extends GetxController {
  late final String email;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    email = Get.arguments as String;
    // Start a timer to periodically check email verification status
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      checkEmailVerification();
    });
  }

  Future<void> checkEmailVerification() async {
    await FirebaseAuth.instance.currentUser?.reload();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.emailVerified) {
      _timer?.cancel();
      Get.offAllNamed(Routes.login, arguments: {'verified': true});
    }
  }

  // Manually resend verification email
  Future<void> resendVerificationEmail() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
      Get.snackbar(
        "Email Terkirim",
        "Email verifikasi baru telah dikirimkan ke $email.",
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
