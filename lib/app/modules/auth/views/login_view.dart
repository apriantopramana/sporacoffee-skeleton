import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spora_coffee/app/modules/auth/controllers/auth_controller.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final AuthController controller = Get.find();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildLottieAnimation(),
              const SizedBox(height: 20),
              _buildWelcomeText(textTheme),
              const SizedBox(height: 10),
              Text("Log in to your account", style: textTheme.titleMedium),
              const SizedBox(height: 20),
              _buildEmailField(theme),
              const SizedBox(height: 20),
              _buildPasswordField(theme),
              const SizedBox(height: 15),
              _buildForgotPasswordButton(textTheme),
              const SizedBox(height: 20),
              _buildLoginButton(theme, textTheme),
              const SizedBox(height: 20),
              _buildOrContinueWith(textTheme),
              const SizedBox(height: 20),
              _buildGoogleSignInButton(textTheme),
              const SizedBox(height: 10),
              _buildRegisterButton(theme, textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLottieAnimation() {
    return FadeInDown(
      delay: const Duration(milliseconds: 1400),
      duration: const Duration(milliseconds: 1500),
      child: Lottie.asset(
        'assets/animations/login_animation.json',
        width: 230,
        height: 230,
      ),
    );
  }

  Widget _buildWelcomeText(TextTheme textTheme) {
    return FadeInDown(
      delay: const Duration(milliseconds: 1200),
      duration: const Duration(milliseconds: 1300),
      child: Text('Welcome Back!', style: textTheme.headlineLarge),
    );
  }

  Widget _buildEmailField(ThemeData theme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 800),
      duration: const Duration(milliseconds: 900),
      child: TextField(
        controller: _emailController,
        decoration: _inputDecoration(
          theme: theme,
          labelText: 'Email',
          hintText: 'admin@spora.com atau user@spora.com',
          prefixIcon: const Icon(Icons.email_outlined),
        ),
      ),
    );
  }

  Widget _buildPasswordField(ThemeData theme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      duration: const Duration(milliseconds: 700),
      child: TextField(
        controller: _passwordController,
        obscureText: true,
        decoration: _inputDecoration(
          theme: theme,
          labelText: 'Password',
          hintText: '(password apapun akan diterima)',
          prefixIcon: const Icon(Icons.lock_outline),
        ),
      ),
    );
  }

  Widget _buildForgotPasswordButton(TextTheme textTheme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      duration: const Duration(milliseconds: 600),
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => Get.toNamed(Routes.forgotPassword),
          child: Text('Forgot Password?', style: textTheme.labelLarge),
        ),
      ),
    );
  }

  Widget _buildLoginButton(ThemeData theme, TextTheme textTheme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
      duration: const Duration(milliseconds: 500),
      child: Obx(() {
        return controller.isLoading.value
            ? Center(
                child: CircularProgressIndicator(
                color: theme.primaryColor,
              ))
            : ElevatedButton(
                onPressed: () => controller.login(
                  _emailController.text,
                  _passwordController.text,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                  'Login',
                  style: textTheme.labelLarge?.copyWith(color: Colors.white),
                ),
              );
      }),
    );
  }

  Widget _buildOrContinueWith(TextTheme textTheme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      duration: const Duration(milliseconds: 400),
      child: Row(
        children: [
          Expanded(child: Divider(color: Colors.black.withAlpha(51))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Or continue with', style: textTheme.bodyMedium),
          ),
          Expanded(child: Divider(color: Colors.black.withAlpha(51))),
        ],
      ),
    );
  }

  Widget _buildGoogleSignInButton(TextTheme textTheme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      duration: const Duration(milliseconds: 300),
      child: OutlinedButton(
        onPressed: () => controller.signInWithGoogle(),
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: Colors.black.withAlpha(51)),
          minimumSize: const Size(double.infinity, 50),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/google.svg',
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 10),
            Text('Sign in with Google', style: textTheme.labelLarge),
          ],
        ),
      ),
    );
  }

  Widget _buildRegisterButton(ThemeData theme, TextTheme textTheme) {
    return FadeInUp(
      delay: const Duration(milliseconds: 100),
      duration: const Duration(milliseconds: 200),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account?", style: textTheme.bodyMedium),
          TextButton(
            onPressed: () => Get.toNamed(Routes.register),
            child: Text(
              'Register',
              style: textTheme.labelLarge?.copyWith(color: theme.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required ThemeData theme,
    required String labelText,
    required String hintText,
    required Widget prefixIcon,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      prefixIcon: prefixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.black.withAlpha(51)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.black.withAlpha(51)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: theme.primaryColor),
      ),
    );
  }
}