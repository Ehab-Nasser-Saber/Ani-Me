import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sizer/sizer.dart';
import 'package:ani_me/core/global_widgets/lottie_animations/naruto_loader.dart';

void main() {
  testWidgets('ProcessingOverLay decodes and renders the bundled Lottie asset',
      (tester) async {
    await tester.pumpWidget(
      Sizer(
        builder: (context, orientation, deviceType) =>
            const MaterialApp(home: ProcessingOverLay()),
      ),
    );
    await tester.pump(); // let the asset load
    expect(find.byType(ProcessingOverLay), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
