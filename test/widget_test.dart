import 'package:digilocker_clone/main.dart';
import 'package:digilocker_clone/services/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Splash boots to Home with Mayank Sharma & 3 issued docs only', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1179, 2556); // iPhone 16 resolution
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = LocalStorageService();
    await tester.pumpWidget(DigiLockerApp(storage: storage));

    expect(find.text('DigiLocker'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Mayank Sharma'), findsOneWidget);
    expect(find.text('Aadhaar Card'), findsOneWidget);
    expect(find.text('UP1620230048192'), findsOneWidget);

    // Tap Aadhaar Card on Home to verify placeholder sheet fits cleanly
    await tester.tap(find.text('Aadhaar Card'));
    await tester.pumpAndSettle();
    expect(find.text('Close Preview'), findsOneWidget);
    await tester.tap(find.text('Close Preview'));
    await tester.pumpAndSettle();

    // Switch to Issued tab via bottom nav
    await tester.tap(find.text('Issued'));
    await tester.pumpAndSettle();

    expect(find.text('My Issued Document (3)'), findsOneWidget);
    expect(find.text('PAN Verification Record'), findsOneWidget);
    expect(find.text('Degree/ Diploma Marksheet'), findsNothing);

    // Tap Driving License in Issued tab to verify UP placeholder sheet
    await tester.tap(find.text('Driving License').last);
    await tester.pumpAndSettle();
    expect(find.text('Close Preview'), findsOneWidget);
    await tester.tap(find.text('Close Preview'));
    await tester.pumpAndSettle();

    // Switch to Search tab
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Most Popular Documents'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);

    // Switch to Menu tab & test Logout -> Login -> PIN 160203
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Mayank Sharma'), findsOneWidget);
    expect(find.text('APP VERSION : 4.4.2'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Logout'), 200);
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    expect(find.text('Login or Create Account'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Enter 6-Digit Security PIN'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '000000');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(
      find.text('Incorrect PIN. Use offline placeholder PIN 160203.'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), '160203');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome, Mayank Sharma'), findsOneWidget);
  });
}
