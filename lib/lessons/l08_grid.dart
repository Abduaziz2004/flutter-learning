import 'package:material_ui/material_ui.dart';

/// Panjara. maxCrossAxisExtent bitta katakning eng katta enini beradi:
/// telefonda 2-3 ustun, planshetda o'zi ko'payadi.
class GridLesson extends StatefulWidget {
  const GridLesson({super.key});

  @override
  State<GridLesson> createState() => _GridLessonState();
}

class _GridLessonState extends State<GridLesson> {
  static const _fruits = ['🍎', '🍇', '🍑', '🍓', '🍉', '🍋', '🍒', '🥝', '🍐', '🍊', '🍍', '🥭'];
  final _liked = <int>{}; // Set: bir xil element ikki marta tushmaydi

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Padding(padding: const EdgeInsets.all(12), child: Text('Tanlangan: ${_liked.length}')),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 120,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: _fruits.length,
            itemBuilder: (context, index) {
              final liked = _liked.contains(index);
              return Material(
                color: liked ? colors.primaryContainer : colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias, // to'lqin burchakdan chiqmasin
                child: InkWell(
                  // InkWell — bosilganda to'lqin beradigan maydon
                  onTap: () => setState(() {
                    liked ? _liked.remove(index) : _liked.add(index);
                  }),
                  child: Center(child: Text(_fruits[index], style: const TextStyle(fontSize: 40))),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
