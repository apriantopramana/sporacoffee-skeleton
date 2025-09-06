import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/data/models/user_model.dart';
import 'package:spora_coffee/app/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Selamat datang, ${controller.user?.name ?? 'Tamu'}!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Role Anda: ${controller.user?.role.name}'),
              const SizedBox(height: 32),

              // Widget ini hanya akan tampil jika rolenya admin
              if (controller.user?.role == UserRole.admin)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.admin_panel_settings, color: Colors.black54),
                      SizedBox(width: 8),
                      Text('Panel Khusus Admin'),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
