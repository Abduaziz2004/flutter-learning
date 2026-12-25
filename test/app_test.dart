import 'dart:io';

import 'package:flutter_learning/app/code_view.dart';
import 'package:flutter_learning/app/progress.dart';
import 'package:flutter_learning/lessons.dart';
import 'package:flutter_learning/lessons/l12_notifier.dart';
import 'package:flutter_learning/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  test('har bir dars fayli ro\'yxatda va aksincha', () {
    final files = Directory(
      'lib/lessons',
    ).listSync().map((f) => f.uri.pathSegments.last.replaceAll('.dart', '')).toList()..sort();
    expect(lessons.map((l) => l.file), files);
  });

  test('ranglash kodning birorta belgisini ham yo\'qotmaydi', () {
    for (final lesson in lessons) {
      final code = File(lesson.asset).readAsStringSync();
      final spans = highlight(code, const ColorScheme.light());
      expect(spans.map((s) => s.text).join(), code, reason: lesson.file);
    }
  });

  testWidgets('bosh sahifa: darsni ochish, belgilash va saqlash', (tester) async {
    final saved = await progress();
    await tester.pumpWidget(LearningApp(progress: saved));
    expect(find.text('0 / 12 dars o\'rganildi'), findsOneWidget);
    await tester.tap(find.text('1. Birinchi widget'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('O\'rgandim deb belgilash'));
    await tester.tap(find.byTooltip('Keyingi dars'));
    await tester.pumpAndSettle();
    expect(find.text('2. Joylashtirish'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('1 / 12 dars o\'rganildi'), findsOneWidget);
    expect((await Progress.load()).isDone('l01_text'), isTrue);
  });

  testWidgets('tungi rejim tugmasi', (tester) async {
    await tester.pumpWidget(LearningApp(progress: await progress()));
    await tester.tap(find.byTooltip('Tungi rejim'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Yorug\' rejim'), findsOneWidget);
  });

  testWidgets('4-dars: hisob noldan pastga tushmaydi, bo\'lim almashsa saqlanadi', (tester) async {
    await open(tester, 4);
    await tester.tap(find.byTooltip('Kamaytirish'));
    await tester.tap(find.byTooltip('Oshirish'));
    await tester.tap(find.text('Kod'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Namuna'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('6-dars: forma xatoni ko\'rsatadi va to\'g\'risini qabul qiladi', (tester) async {
    await open(tester, 6);
    await tester.tap(find.text('Kirish'));
    await tester.pump();
    expect(find.text('Kamida 8 belgi'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, '90 123 45 67');
    await tester.enterText(find.byType(TextFormField).last, 'parol2026');
    await tester.tap(find.text('Kirish'));
    await tester.pump();
    expect(find.text('Qabul qilindi: +998 90 123 45 67'), findsOneWidget);
  });

  testWidgets('7-dars: o\'chirish va qaytarish', (tester) async {
    await open(tester, 7);
    await tester.tap(find.byTooltip('O\'chirish').at(1));
    await tester.pumpAndSettle();
    expect(find.text('Sut'), findsNothing);
    await tester.tap(find.text('Qaytarish'));
    await tester.pumpAndSettle();
    expect(find.text('Sut'), findsOneWidget);
    await tester.drag(find.text('Non'), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Non'), findsNothing);
  });

  testWidgets('9-dars: tanlangan shahar qaytadi', (tester) async {
    await open(tester, 9);
    await tester.tap(find.text('Shaharni tanlash'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buxoro'));
    await tester.pumpAndSettle();
    expect(find.text('Tanlandi: Buxoro'), findsOneWidget);
  });

  testWidgets('10-dars: yuklanmoqda, xato va tayyor holatlari', (tester) async {
    await open(tester, 10);
    expect(find.text('Dart tezlashdi'), findsOneWidget);
    await tester.tap(find.text('Xato bilan'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.textContaining('Yuklab bo\'lmadi'), findsOneWidget);
  });

  test('12-dars: savat hisobi', () {
    var changes = 0;
    final cart = Cart()..addListener(() => changes++);
    cart
      ..change('☕️ Kofe', 1)
      ..change('☕️ Kofe', 1)
      ..change('🍰 Tort', 1)
      ..change('🥐 Kruassan', -1);
    expect(cart.total, 68000);
    expect(changes, 3);
  });
}
