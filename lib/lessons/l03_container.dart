import 'package:material_ui/material_ui.dart';

/// Container — bezakli quti, Stack — ustma-ust qatlamlar.
/// Birga ishlatilsa, tayyor mahsulot kartasi chiqadi.
class ContainerLesson extends StatelessWidget {
  const ContainerLesson({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Stack(
          clipBehavior: Clip.none, // belgi chetdan chiqib tursin
          children: [
            Container(
              width: 220,
              padding: const EdgeInsets.all(20), // ichki bo'sh joy
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.outlineVariant),
                boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 16, offset: Offset(0, 6))],
              ),
              child: const Column(
                children: [
                  Text('🎧', style: TextStyle(fontSize: 64)),
                  SizedBox(height: 8),
                  Text('Quloqchin', style: TextStyle(fontSize: 18)),
                  Text('250 000 so\'m'),
                ],
              ),
            ),
            // Positioned faqat Stack ichida ishlaydi
            Positioned(
              top: -10,
              right: -10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: colors.error, borderRadius: BorderRadius.circular(20)),
                child: Text('-20%', style: TextStyle(color: colors.onError)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
