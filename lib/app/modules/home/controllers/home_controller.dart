import 'package:get/get.dart';
import 'package:spora_coffee/app/data/models/user_model.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class HomeController extends GetxController {
  final AuthService authService = Get.find();

  // Getter untuk mempermudah akses data user dari view
  User? get user => authService.user;

  void logout() {
    authService.logout();
    Get.offAllNamed(Routes.login);
  }
}
