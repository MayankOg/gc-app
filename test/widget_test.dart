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
    expect(find.text('UP8620230048192'), findsOneWidget);
    expect(find.text('New in DigiLocker'), findsOneWidget);

    // Tap View All Credentials -> VerifiableCredentialScreen
    await tester.tap(find.text('View All Credentials'));
    await tester.pumpAndSettle();
    expect(find.text('Verifiable Credential'), findsOneWidget);
    expect(find.text('Get a Verified Credential Now!'), findsOneWidget);
    expect(find.text('Add Credential'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Tap Aadhaar Card on Home to verify exact AadhaarCardScreen
    await tester.tap(find.text('Aadhaar Card'));
    await tester.pumpAndSettle();
    expect(find.text('xxxxxxxx1380'), findsOneWidget);
    expect(
      find.textContaining('Sarasvati kunj, Munshi gajadhar singh marg'),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Switch to Issued tab via bottom nav
    await tester.tap(find.text('Issued'));
    await tester.pumpAndSettle();

    expect(find.text('My Issued Document (3)'), findsOneWidget);
    expect(find.text('PAN Verification Record'), findsOneWidget);
    expect(find.text('Degree/ Diploma Marksheet'), findsNothing);

    // Tap Driving License in Issued tab to verify exact DrivingLicenseScreen
    await tester.tap(find.text('Driving License').last);
    await tester.pumpAndSettle();
    expect(find.text('MAYANK SHARMA'), findsOneWidget);
    expect(find.text('UP86 20230048192'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Tap to Zoom'), 200);
    await tester.tap(find.text('Tap to Zoom'));
    await tester.pumpAndSettle();
    expect(find.text('Verified DigiLocker QR'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Tap PAN Verification Record in Issued tab to verify exact PanCardScreen
    await tester.tap(find.text('PAN Verification Record'));
    await tester.pumpAndSettle();
    expect(find.text('PAN CARD'), findsOneWidget);
    expect(find.text('ODWPS8702N'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // Switch to Search tab
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.text('Most Popular Documents'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('New in DigiLocker'), findsOneWidget);

    // Switch to Menu tab & test My Profile -> Logout -> Login -> PIN 160203
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Mayank Sharma'), findsOneWidget);
    expect(find.text('APP VERSION : 4.4.2'), findsOneWidget);

    await tester.tap(find.text('Mayank Sharma'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Generate vCard'), findsOneWidget);
    expect(find.text('16-02-2003'), findsOneWidget);
    expect(find.text('8448712108'), findsOneWidget);
    expect(find.text('Add Email'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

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
