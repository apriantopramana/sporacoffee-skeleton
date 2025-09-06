// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:spora_coffee/app/data/services/auth_service.dart';
import 'package:spora_coffee/app/modules/auth/views/login_view.dart';

void main() {
  // Initialize the AuthService before running tests
  setUp(() async {
    await Get.putAsync(() async => AuthService());
  });

  // Clear dependencies after tests
  tearDown(() {
    Get.reset();
  });

  testWidgets('Login page has a title and a button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      GetMaterialApp(
        home: LoginView(),
      ),
    );

    // Verify that our login page has a title in the AppBar.
    expect(find.descendant(of: find.byType(AppBar), matching: find.text('Login')), findsOneWidget);

    // Verify that our login page has a login button.
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
