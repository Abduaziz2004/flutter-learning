import 'package:material_ui/material_ui.dart';

/// Ekranlar kartalar dastasi kabi: push ustiga qo'yadi, pop olib tashlaydi.
/// Yangi ekran natija qaytarishi ham mumkin.
class NavigationLesson extends StatefulWidget {
  const NavigationLesson({super.key});

  @override
  State<NavigationLesson> createState() => _NavigationLessonState();
}

class _NavigationLessonState extends State<NavigationLesson> {
  String? _city;

  Future<void> _choose() async {
    // await: foydalanuvchi qaytguncha shu yerda kutamiz
    final city = await Navigator.of(context)
        .push<String>(MaterialPageRoute(builder: (_) => const _CityScreen()));
    // city == null: hech narsa tanlamay orqaga qaytgan
    if (city != null && mounted) setState(() => _city = city);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _city == null ? 'Shahar tanlanmagan' : 'Tanlandi: $_city',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _choose, child: const Text('Shaharni tanlash')),
        ],
      ),
    );
  }
}

class _CityScreen extends StatelessWidget {
  const _CityScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shaharni tanlang')), // orqaga tugmasi o'zi chiqadi
      body: ListView(
        children: [
          for (final city in ['Farg\'ona', 'Toshkent', 'Samarqand', 'Buxoro'])
            ListTile(
              title: Text(city),
              onTap: () => Navigator.of(context).pop(city), // natija bilan yopish
            ),
        ],
      ),
    );
  }
}
