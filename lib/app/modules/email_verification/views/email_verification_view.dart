import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';
import '../controllers/email_verification_controller.dart';

class EmailVerificationView extends GetView<EmailVerificationController> {
  const EmailVerificationView({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.email_outlined,
                size: 120,
                color: Color(0xFF274F35),
              ),
              const SizedBox(height: 48),
              Text(
                'Verifikasi Email Anda',
                textAlign: TextAlign.center,
                style: Get.textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: Get.textTheme.bodyLarge,
                  children: [
                    const TextSpan(text: 'Kami telah mengirimkan tautan verifikasi ke '),
                    TextSpan(
                      text: controller.email,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const TextSpan(text: '. Silakan periksa kotak masuk Anda.'),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF274F35),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Mengecek status verifikasi...',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium,
              ),
              const SizedBox(height: 48),
              Text(
                "Tidak menerima email?",
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium,
              ),
              TextButton(
                onPressed: () => controller.resendVerificationEmail(),
                child: Text(
                  'Kirim Ulang Email',
                  style: Get.textTheme.labelLarge?.copyWith(color: theme.primaryColor),
                ),
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: () => Get.offAllNamed(Routes.login),
                icon: const Icon(Icons.arrow_back, size: 16),
                label: const Text("Kembali ke Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
