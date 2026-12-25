import 'package:material_ui/material_ui.dart';

/// Eng oson animatsiya: nomi Animated bilan boshlanadigan widget'lar.
/// Qiymatni o'zgartirsangiz, oraliq kadrlarni o'zi chizadi.
class AnimationLesson extends StatefulWidget {
  const AnimationLesson({super.key});

  @override
  State<AnimationLesson> createState() => _AnimationLessonState();
}

class _AnimationLessonState extends State<AnimationLesson> {
  bool _day = true;

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 600);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            button: true,
            label: _day ? 'Tunga o\'tish' : 'Kunga o\'tish',
            child: GestureDetector(
              onTap: () => setState(() => _day = !_day),
              child: AnimatedContainer(
                duration: duration,
                curve: Curves.easeInOut, // sekin boshlanib, sekin tugaydi
                width: 200,
                height: 100,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _day ? const Color(0xFF6EC6FF) : const Color(0xFF1B2A49),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: AnimatedAlign(
                  duration: duration,
                  curve: Curves.easeOutBack, // biroz oshib ketib, joyiga qaytadi
                  alignment: _day ? Alignment.centerLeft : Alignment.centerRight,
                  child: AnimatedRotation(
                    duration: duration,
                    turns: _day ? 0 : 1, // 1 = to'liq bir aylanish
                    child: Text(_day ? '☀️' : '🌙', style: const TextStyle(fontSize: 56)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Eski matn yo'qolib, yangisi paydo bo'ladi. key har xil bo'lishi shart.
          AnimatedSwitcher(
            duration: duration,
            child: Text(
              _day ? 'Xayrli kun!' : 'Xayrli tun!',
              key: ValueKey(_day),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ],
      ),
    );
  }
}
