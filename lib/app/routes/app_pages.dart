import 'package:get/get.dart';

import 'package:spora_coffee/app/modules/auth/bindings/auth_binding.dart';
import 'package:spora_coffee/app/modules/auth/views/login_view.dart';
import 'package:spora_coffee/app/modules/home/bindings/home_binding.dart';
import 'package:spora_coffee/app/modules/home/views/home_view.dart';
import 'package:spora_coffee/app/modules/forgot_password/bindings/forgot_password_binding.dart';
import 'package:spora_coffee/app/modules/forgot_password/views/forgot_password_view.dart';
import 'package:spora_coffee/app/modules/forgot_password/views/forgot_password_success_view.dart';
import 'package:spora_coffee/app/modules/register/bindings/register_binding.dart';
import 'package:spora_coffee/app/modules/register/views/register_view.dart';

import 'package:spora_coffee/app/modules/email_verification/bindings/email_verification_binding.dart';
import 'package:spora_coffee/app/modules/email_verification/views/email_verification_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.login;

  static final routes = [
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.forgotPasswordSuccess,
      page: () => const ForgotPasswordSuccessView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.emailVerification,
      page: () => const EmailVerificationView(),
      binding: EmailVerificationBinding(),
    ),
  ];
}
