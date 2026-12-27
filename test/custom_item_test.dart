import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_surrah/core/app_widgets/custom_item.dart';

void main() {
  testWidgets('expanded CustomItem lays out its scrollable child', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 300,
              child: CustomItem(
                expand: true,
                title: 'Icon',
                child: ListView(children: const [ListTile(title: Text('One'))]),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('One'), findsOneWidget);
  });
}
