import 'package:material_ui/material_ui.dart';

import '../lessons.dart';
import 'code_view.dart';
import 'progress.dart';

/// Dars ekrani: telefonda uchta bo'lim, keng ekranda namuna va kod yonma-yon.
class LessonPage extends StatelessWidget {
  const LessonPage({super.key, required this.index, required this.progress});

  final int index;
  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final lesson = lessons[index];
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final demo = _Demo(child: lesson.demo);
    final notes = _Notes(lesson: lesson);
    final code = CodeView(asset: lesson.asset);

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text('${index + 1}. ${lesson.title}'),
        bottom: wide
            ? null
            : const TabBar(
                tabs: [
                  Tab(text: 'Namuna'),
                  Tab(text: 'Izoh'),
                  Tab(text: 'Kod'),
                ],
              ),
      ),
      body: wide
          ? Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      Expanded(flex: 3, child: demo),
                      const Divider(height: 1),
                      Expanded(flex: 2, child: notes),
                    ],
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(flex: 5, child: code),
              ],
            )
          : TabBarView(children: [demo, notes, code]),
      bottomNavigationBar: _Bottom(index: index, progress: progress),
    );
    return wide ? scaffold : DefaultTabController(length: 3, child: scaffold);
  }
}

/// Boshqa bo'limga o'tib qaytganda namunadagi holat yo'qolmasin.
class _Demo extends StatefulWidget {
  const _Demo({required this.child});

  final Widget child;

  @override
  State<_Demo> createState() => _DemoState();
}

class _DemoState extends State<_Demo> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

class _Notes extends StatelessWidget {
  const _Notes({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(lesson.widgets, style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.primary)),
        const SizedBox(height: 12),
        for (final point in lesson.points)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(point, style: theme.textTheme.bodyLarge),
          ),
        const SizedBox(height: 6),
        Card.filled(
          color: theme.colorScheme.secondaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '✍️ Mashq: ${lesson.task}',
              style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSecondaryContainer),
            ),
          ),
        ),
      ],
    );
  }
}

class _Bottom extends StatelessWidget {
  const _Bottom({required this.index, required this.progress});

  final int index;
  final Progress progress;

  void _go(BuildContext context, int to) {
    ScaffoldMessenger.of(context).clearSnackBars();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LessonPage(index: to, progress: progress),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final file = lessons[index].file;
    return BottomAppBar(
      child: Row(
        children: [
          IconButton(
            tooltip: 'Oldingi dars',
            onPressed: index == 0 ? null : () => _go(context, index - 1),
            icon: const Icon(Icons.arrow_back),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: progress,
              builder: (context, _) {
                final done = progress.isDone(file);
                return TextButton.icon(
                  onPressed: () => progress.toggle(file),
                  icon: Icon(done ? Icons.check_circle : Icons.circle_outlined),
                  label: Text(
                    done ? 'O\'rgandim' : 'O\'rgandim deb belgilash',
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            ),
          ),
          IconButton(
            tooltip: 'Keyingi dars',
            onPressed: index == lessons.length - 1 ? null : () => _go(context, index + 1),
            icon: const Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
