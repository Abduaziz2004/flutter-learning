import 'package:material_ui/material_ui.dart';

/// Matn kiritish. TextEditingController yozilgan matnni o'qish va
/// o'zgartirish imkonini beradi.
class InputLesson extends StatefulWidget {
  const InputLesson({super.key});

  @override
  State<InputLesson> createState() => _InputLessonState();
}

class _InputLessonState extends State<InputLesson> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose(); // controller'ni yopish shart, aks holda xotira band qoladi
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final name = _name.text.trim();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _name,
          maxLength: 20,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: 'Ismingiz',
            hintText: 'Masalan: Aziza',
            prefixIcon: const Icon(Icons.person_outline),
            border: const OutlineInputBorder(),
            suffixIcon: name.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Tozalash',
                    icon: const Icon(Icons.clear),
                    onPressed: () => setState(_name.clear),
                  ),
          ),
          // Har harfdan keyin ekranni yangilaymiz
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Text(
          name.isEmpty ? 'Ismingizni yozing' : 'Salom, $name! 👋',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ],
    );
  }
}
