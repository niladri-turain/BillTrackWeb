import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bill_track_web/main.dart';

void main() {
  testWidgets('Splash screen shows logo and branding', (tester) async {
    await tester.pumpWidget(const BillTrackWebApp());

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Powered By'), findsOneWidget);
    expect(find.text('BillTrack'), findsOneWidget);
  });
}
