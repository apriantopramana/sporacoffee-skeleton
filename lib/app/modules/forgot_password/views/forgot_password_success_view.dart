import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class ForgotPasswordSuccessView extends StatelessWidget {
  const ForgotPasswordSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.mark_email_read_outlined,
              size: 120,
              color: Color(0xFF274F35),
            ),
            const SizedBox(height: 48),
            Text(
              'Email Terkirim!',
              textAlign: TextAlign.center,
              style: Get.textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              'Kami telah mengirimkan tautan untuk mengatur ulang kata sandi Anda. Silakan periksa kotak masuk email Anda.',
              textAlign: TextAlign.center,
              style: Get.textTheme.bodyLarge,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => Get.offAllNamed(Routes.login),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF274F35),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Kembali ke Login'),
            ),
          ],
        ),
      ),
    );
  }
}
