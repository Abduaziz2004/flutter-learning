import 'package:material_ui/material_ui.dart';

/// O'zgaradigan widget ikki qismdan iborat: StatefulWidget va uning State'i.
/// Ma'lumot State ichida turadi.
class StateLesson extends StatefulWidget {
  const StateLesson({super.key});

  @override
  State<StateLesson> createState() => _StateLessonState();
}

class _StateLessonState extends State<StateLesson> {
  int _count = 0;

  void _change(int by) {
    // setState Flutter'ga "ekranni qayta chiz" deydi.
    // Usiz _count o'zgaradi, lekin ekran eski holicha qoladi.
    setState(() => _count += by);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$_count', style: Theme.of(context).textTheme.displayLarge),
          Text(_count.isEven ? 'juft son' : 'toq son'),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton.filledTonal(
                tooltip: 'Kamaytirish',
                // onPressed null bo'lsa, tugma o'zi o'chiq holatga o'tadi
                onPressed: _count == 0 ? null : () => _change(-1),
                icon: const Icon(Icons.remove),
              ),
              const SizedBox(width: 16),
              IconButton.filled(
                tooltip: 'Oshirish',
                onPressed: () => _change(1),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
