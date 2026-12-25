import 'package:flutter_learning/lessons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  // Sig'may qolgan (overflow) widget testni yiqitadi
  for (final (name, size) in [
    ('kichik telefon', const Size(320, 568)),
    ('yotqizilgan telefon', const Size(740, 360)),
    ('kompyuter', const Size(1280, 720)),
  ]) {
    for (final (i, lesson) in lessons.indexed) {
      testWidgets('$name: ${i + 1}. ${lesson.title}', (tester) async {
        await open(tester, i + 1, size: size);
        if (size.width < 900) {
          for (final tab in ['Izoh', 'Kod', 'Namuna']) {
            await tester.tap(find.text(tab));
            await tester.pumpAndSettle();
          }
        }
        expect(tester.takeException(), isNull);
      });
    }
  }
}
