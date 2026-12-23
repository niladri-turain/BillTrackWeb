import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bill_track_web/main.dart';
import 'package:bill_track_web/screens/business_setup_screen.dart';

void main() {
  testWidgets('Splash shows branding, then moves to welcome', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Powered By'), findsOneWidget);
    expect(find.text('BillTrack'), findsOneWidget);

    // Splash waits 2 seconds before moving on.
    await tester.pumpAndSettle(const Duration(seconds: 3));

    expect(find.text('Welcome To BillTrack'), findsOneWidget);
  });

  testWidgets('Welcome has no overflow on small and large windows', (
    tester,
  ) async {
    for (final size in const [
      Size(1100, 720),
      Size(400, 500),
      Size(260, 320),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      // UniqueKey forces a fresh app each time, so each size starts on splash.
      await tester.pumpWidget(BillTrackWebApp(key: UniqueKey()));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Walk through all three onboarding pages.
      for (var i = 0; i < 2; i++) {
        expect(tester.takeException(), isNull, reason: 'size $size page $i');
        await tester.tap(find.byType(ElevatedButton));
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull, reason: 'size $size last page');
    }
  });

  testWidgets('Welcome Skip goes to login', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));

    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    expect(find.text('Log in to manage your bills'), findsOneWidget);
  });

  testWidgets('Login has no overflow on small and large windows', (
    tester,
  ) async {
    for (final size in const [
      Size(1100, 720),
      Size(400, 500),
      Size(260, 320),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(BillTrackWebApp(key: UniqueKey()));
      await tester.pumpAndSettle(const Duration(seconds: 3));
      await tester.tap(find.text('SKIP'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'login at $size');
    }
  });

  testWidgets('Login asks for a valid phone number before OTP', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('GET OTP'));
    await tester.pump();

    expect(find.text('Enter a valid 10-digit phone number.'), findsOneWidget);
  });

  testWidgets('Login with a valid number opens OTP screen', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '9123456789');
    await tester.tap(find.text('GET OTP'));
    await tester.pumpAndSettle();

    expect(find.text('Verify Your Mobile Number'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));
  });

  testWidgets('OTP has no overflow on small and large windows', (tester) async {
    for (final size in const [
      Size(1100, 720),
      Size(400, 500),
      Size(260, 320),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(BillTrackWebApp(key: UniqueKey()));
      await tester.pumpAndSettle(const Duration(seconds: 3));
      await tester.tap(find.text('SKIP'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '9123456789');
      await tester.tap(find.text('GET OTP'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'otp at $size');
    }
  });

  testWidgets('Entering all 4 OTP digits runs verify', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '9123456789');
    await tester.tap(find.text('GET OTP'));
    await tester.pumpAndSettle();

    final boxes = find.byType(TextField);
    for (var i = 0; i < 4; i++) {
      await tester.enterText(boxes.at(i), '1');
      await tester.pump();
    }
    await tester.pump();

    expect(find.text('Set Up Your Business'), findsOneWidget);
  });

  testWidgets('Business setup asks for a name before continuing', (
    tester,
  ) async {
    await tester.pumpWidget(const BillTrackWebApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '9123456789');
    await tester.tap(find.text('GET OTP'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 4; i++) {
      await tester.enterText(find.byType(TextField).at(i), '1');
      await tester.pump();
    }
    await tester.pumpAndSettle();

    await tester.tap(find.text('CONTINUE'));
    await tester.pump();

    expect(find.text('Enter your business name.'), findsOneWidget);
  });

  testWidgets('Business setup has no overflow on small and large windows', (
    tester,
  ) async {
    for (final size in const [
      Size(1100, 720),
      Size(400, 500),
      Size(260, 320),
    ]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(key: UniqueKey(), home: const BusinessSetupScreen()),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'step 1 at $size');

      await tester.enterText(find.byType(TextField).first, 'Test Shop');
      await tester.tap(find.text('CONTINUE'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'step 2 at $size');
    }
  });
}
