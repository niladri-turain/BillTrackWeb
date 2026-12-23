import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bill_track_web/main.dart';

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

  testWidgets('Welcome has no overflow on small and large windows',
      (tester) async {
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

    expect(find.text('Login Screen'), findsOneWidget);
  });
}
