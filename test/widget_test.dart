// FIX: the old template "counter" test never matched this app and always
// failed. Replaced with a simple smoke test that doesn't require Firebase.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ani_me/core/theme/app_theme.dart';

void main() {
  testWidgets('themes build without errors', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: ThemeColors.lightTheme,
      darkTheme: ThemeColors.darkTheme,
      home: const Scaffold(body: Text('Ani-Me')),
    ));
    expect(find.text('Ani-Me'), findsOneWidget);
  });
}
