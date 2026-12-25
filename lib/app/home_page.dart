import 'package:material_ui/material_ui.dart';

import '../lessons.dart';
import 'lesson_page.dart';
import 'progress.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.progress, required this.onToggleTheme});

  final Progress progress;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter darslari'),
        actions: [
          IconButton(
            tooltip: dark ? 'Yorug\' rejim' : 'Tungi rejim',
            onPressed: onToggleTheme,
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListenableBuilder(
            listenable: progress,
            builder: (context, _) {
              final done = lessons.where((l) => progress.isDone(l.file)).length;
              return ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$done / ${lessons.length} dars o\'rganildi',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: done / lessons.length,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                          semanticsLabel: 'O\'rganilgan darslar',
                        ),
                      ],
                    ),
                  ),
                  for (final (i, lesson) in lessons.indexed)
                    ListTile(
                      leading: Icon(lesson.icon, color: theme.colorScheme.primary),
                      title: Text('${i + 1}. ${lesson.title}'),
                      subtitle: Text(lesson.widgets),
                      trailing: progress.isDone(lesson.file)
                          ? Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                              semanticLabel: 'O\'rganilgan',
                            )
                          : const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LessonPage(index: i, progress: progress),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
