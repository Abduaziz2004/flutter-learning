import 'package:material_ui/material_ui.dart';

/// Row bolalarini yonma-yon, Column esa ustma-ust qo'yadi.
/// Tugmalarni bosib, mainAxisAlignment nima qilishini ko'ring.
class LayoutLesson extends StatefulWidget {
  const LayoutLesson({super.key});

  @override
  State<LayoutLesson> createState() => _LayoutLessonState();
}

class _LayoutLessonState extends State<LayoutLesson> {
  MainAxisAlignment _align = MainAxisAlignment.start;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          // Wrap — sig'maganini keyingi qatorga o'tkazadigan Row
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final value in MainAxisAlignment.values)
              ChoiceChip(
                label: Text(value.name),
                selected: value == _align,
                onSelected: (_) => setState(() => _align = value),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          color: colors.surfaceContainerHighest,
          child: Row(mainAxisAlignment: _align, children: const [_Box('1'), _Box('2'), _Box('3')]),
        ),
        const SizedBox(height: 16),
        const Text('Expanded qolgan bo\'sh joyni egallaydi:'),
        const SizedBox(height: 8),
        const Row(
          children: [
            _Box('1'),
            Expanded(child: _Box('Expanded')),
            _Box('3'),
          ],
        ),
      ],
    );
  }
}

class _Box extends StatelessWidget {
  const _Box(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(16),
      color: colors.primary,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: colors.onPrimary),
      ),
    );
  }
}
