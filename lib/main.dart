import 'package:material_ui/material_ui.dart';

import 'app/home_page.dart';
import 'app/progress.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(LearningApp(progress: await Progress.load()));
}

class LearningApp extends StatefulWidget {
  const LearningApp({super.key, required this.progress});

  final Progress progress;

  @override
  State<LearningApp> createState() => _LearningAppState();
}

class _LearningAppState extends State<LearningApp> {
  ThemeMode _mode = ThemeMode.system;

  ThemeData _theme(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B6BCB), brightness: brightness),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter darslari',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _mode,
      home: Builder(
        builder: (context) => HomePage(
          progress: widget.progress,
          onToggleTheme: () => setState(() {
            final dark = Theme.of(context).brightness == Brightness.dark;
            _mode = dark ? ThemeMode.light : ThemeMode.dark;
          }),
        ),
      ),
    );
  }
}
