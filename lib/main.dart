import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  Get.put(AuthService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GetMaterialApp(
      title: 'Spora Coffee',
      theme: ThemeData(
        primaryColor: const Color(0xFF274F35),
        primarySwatch: const MaterialColor(
          0xFF274F35,
          <int, Color>{
            50: Color(0xFFE5EAE7),
            100: Color(0xFFBFCFCA),
            200: Color(0xFF94B2A9),
            300: Color(0xFF699588),
            400: Color(0xFF497F6F),
            500: Color(0xFF274F35),
            600: Color(0xFF234830),
            700: Color(0xFF1E3F2A),
            800: Color(0xFF193624),
            900: Color(0xFF10261A),
          },
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: GoogleFonts.urbanistTextTheme(textTheme).copyWith(
          bodyLarge: textTheme.bodyLarge?.copyWith(color: Colors.black87),
          bodyMedium: textTheme.bodyMedium?.copyWith(color: Colors.black87),
          labelLarge: textTheme.labelLarge?.copyWith(color: Colors.black, fontWeight: FontWeight.w600),
          headlineLarge: textTheme.headlineLarge?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
          headlineSmall: textTheme.headlineSmall?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
          titleLarge: textTheme.titleLarge?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
