import 'package:material_ui/material_ui.dart';

/// Internetdan kelgandek javob: bir soniyadan keyin ma'lumot yoki xato.
Future<List<String>> loadNews({required bool fail}) async {
  await Future<void>.delayed(const Duration(seconds: 1));
  if (fail) throw Exception('Internet yo\'q');
  return ['Flutter yangilandi', 'Dart tezlashdi', 'Yangi dars chiqdi'];
}

/// Kutish paytida doim uch holat bor: yuklanmoqda, xato, tayyor.
/// Uchalasini ham ko'rsatish kerak.
class FutureLesson extends StatefulWidget {
  const FutureLesson({super.key});

  @override
  State<FutureLesson> createState() => _FutureLessonState();
}

class _FutureLessonState extends State<FutureLesson> {
  // Future'ni build() ichida yaratmang: ekran har chizilganda qayta yuklanadi
  late Future<List<String>> _news = loadNews(fail: false);

  void _reload({required bool fail}) {
    // Bu yerda => emas, { } kerak: => Future'ni qaytarib yuboradi va setState xato beradi
    setState(() {
      _news = loadNews(fail: fail);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton(onPressed: () => _reload(fail: false), child: const Text('Yuklash')),
              OutlinedButton(onPressed: () => _reload(fail: true), child: const Text('Xato bilan')),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<String>>(
            future: _news,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text('😕 Yuklab bo\'lmadi. Qayta urinib ko\'ring.'));
              }
              return ListView(
                children: [
                  for (final title in snapshot.data!)
                    ListTile(leading: const Icon(Icons.article_outlined), title: Text(title)),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
