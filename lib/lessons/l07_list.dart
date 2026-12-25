import 'package:material_ui/material_ui.dart';

/// Uzun ro'yxat uchun ListView.builder: faqat ekranda ko'ringan qatorlarni
/// yaratadi, shuning uchun mingta element ham sekinlashtirmaydi.
class ListLesson extends StatefulWidget {
  const ListLesson({super.key});

  @override
  State<ListLesson> createState() => _ListLessonState();
}

class _ListLessonState extends State<ListLesson> {
  final _items = ['Non', 'Sut', 'Tuxum', 'Choy'];
  int _next = 1;

  void _add() => setState(() => _items.insert(0, 'Yangi mahsulot ${_next++}'));

  void _remove(int index) {
    final removed = _items[index];
    setState(() => _items.removeAt(index));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$removed o\'chirildi'),
          action: SnackBarAction(
            label: 'Qaytarish',
            onPressed: () {
              // Ekran yopilgan bo'lsa setState chaqirib bo'lmaydi
              if (mounted) {
                setState(() => _items.insert(index.clamp(0, _items.length), removed));
              }
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            onPressed: _add,
            icon: const Icon(Icons.add),
            label: const Text('Qo\'shish'),
          ),
        ),
        Expanded(
          child: _items.isEmpty
              ? const Center(child: Text('Ro\'yxat bo\'sh'))
              : ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) => Dismissible(
                    // key qaysi qator surilganini aniqlaydi, takrorlanmasin
                    key: ValueKey(_items[index]),
                    background: ColoredBox(color: Theme.of(context).colorScheme.errorContainer),
                    onDismissed: (_) => _remove(index),
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(_items[index]),
                      trailing: IconButton(
                        tooltip: 'O\'chirish',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _remove(index),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
