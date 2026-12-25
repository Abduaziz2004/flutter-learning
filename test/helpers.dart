import 'package:flutter/services.dart';
import 'package:flutter_learning/app/lesson_page.dart';
import 'package:flutter_learning/app/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Progress> progress() {
  rootBundle.clear(); // oldingi testning keshi yangi testda tugamay osilib qoladi
  SharedPreferences.setMockInitialValues({});
  return Progress.load();
}

/// Darsni berilgan ekran o'lchamida ochadi.
Future<void> open(WidgetTester tester, int number, {Size size = const Size(390, 800)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final saved = await progress();
  await tester.pumpWidget(
    MaterialApp(
      home: LessonPage(index: number - 1, progress: saved),
    ),
  );
  await tester.pump(const Duration(seconds: 2)); // 10-darsning yuklanishi ham tugasin
  await tester.pumpAndSettle();
}
