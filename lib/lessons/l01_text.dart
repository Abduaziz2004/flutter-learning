import 'package:material_ui/material_ui.dart';

/// Ekrandagi hamma narsa — widget. O'zgarmaydigan widget StatelessWidget'dan
/// yasaladi va build() nima ko'rsatishni qaytaradi.
class TextLesson extends StatelessWidget {
  const TextLesson({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Salom, Flutter!', style: TextStyle(fontSize: 28)),
          const SizedBox(height: 12), // orasidagi bo'sh joy
          Text(
            'Qalin va rangli',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: colors.primary, // rangni mavzudan oling: tungi rejim ham ishlaydi
            ),
          ),
          const SizedBox(height: 12),
          // Bitta matn ichida turli uslub
          const Text.rich(
            TextSpan(
              text: 'Narxi: ',
              children: [
                TextSpan(
                  text: '50 000',
                  style: TextStyle(decoration: TextDecoration.lineThrough),
                ),
                TextSpan(
                  text: '  39 000 so\'m',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(
            width: 200,
            child: Text(
              'Juda uzun matn joyga sig\'masa, oxiri uch nuqta bilan tugaydi',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
