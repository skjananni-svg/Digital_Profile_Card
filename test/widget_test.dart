// ignore_for_file: avoid_relative_lib_imports

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('Profile card works in portrait and landscape', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;

    tester.view.physicalSize = Size(320, 640);
    await tester.pumpWidget(buildProfileApp());
    expect(find.text('Jan'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = Size(640, 320);
    await tester.pumpAndSettle();
    expect(find.text('Follow'), findsOneWidget);
    expect(tester.takeException(), isNull);

    addTearDown(tester.view.reset);
  });
}
