import 'package:material_ui/material_ui.dart';

/// Savat mantig'i widget'lardan alohida klassda. Shunda uni bir nechta ekran
/// birga ishlatadi va ekransiz ham test qilsa bo'ladi.
class Cart extends ChangeNotifier {
  static const prices = {'☕️ Kofe': 18000, '🥐 Kruassan': 15000, '🍰 Tort': 32000};
  final _counts = <String, int>{};

  int count(String name) => _counts[name] ?? 0;

  int get total {
    var sum = 0;
    for (final MapEntry(key: name, value: count) in _counts.entries) {
      sum += prices[name]! * count;
    }
    return sum;
  }

  void change(String name, int by) {
    final value = count(name) + by;
    if (value < 0) return;
    _counts[name] = value;
    notifyListeners(); // tinglayotgan widget'larga "o'zgardim" deb xabar beradi
  }
}

class NotifierLesson extends StatefulWidget {
  const NotifierLesson({super.key});

  @override
  State<NotifierLesson> createState() => _NotifierLessonState();
}

class _NotifierLessonState extends State<NotifierLesson> {
  final _cart = Cart();

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder savat o'zgarganda faqat o'z ichini qayta chizadi
    return ListenableBuilder(
      listenable: _cart,
      builder: (context, _) => ListView(
        children: [
          for (final MapEntry(key: name, value: price) in Cart.prices.entries)
            ListTile(
              title: Text(name),
              subtitle: Text('$price so\'m'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Kamaytirish',
                    onPressed: _cart.count(name) == 0 ? null : () => _cart.change(name, -1),
                    icon: const Icon(Icons.remove),
                  ),
                  Text('${_cart.count(name)}'),
                  IconButton(
                    tooltip: 'Qo\'shish',
                    onPressed: () => _cart.change(name, 1),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          const Divider(),
          ListTile(
            title: const Text('Jami'),
            trailing: Text('${_cart.total} so\'m', style: Theme.of(context).textTheme.titleLarge),
          ),
        ],
      ),
    );
  }
}
