import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Dars faylini o'qib, ranglab ko'rsatadi.
class CodeView extends StatefulWidget {
  const CodeView({super.key, required this.asset});

  final String asset;

  @override
  State<CodeView> createState() => _CodeViewState();
}

class _CodeViewState extends State<CodeView> {
  late final Future<String> _code = rootBundle.loadString(widget.asset);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surfaceContainerLow,
      child: FutureBuilder<String>(
        future: _code,
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Kodni ochib bo\'lmadi'));
          final code = snapshot.data?.replaceAll('\r\n', '\n');
          if (code == null) return const Center(child: CircularProgressIndicator());
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
                child: Row(
                  children: [
                    Expanded(child: Text(widget.asset, overflow: TextOverflow.ellipsis)),
                    IconButton(
                      tooltip: 'Nusxalash',
                      icon: const Icon(Icons.copy),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: code));
                        if (context.mounted) {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(const SnackBar(content: Text('Kod nusxalandi')));
                        }
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    child: SelectionArea(
                      child: Text.rich(
                        TextSpan(children: highlight(code, colors)),
                        style: const TextStyle(fontFamily: 'RobotoMono', fontSize: 13, height: 1.55),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

final _token = RegExp(
  r"(?<comment>//.*)"
  r"|(?<string>r?'(?:\\.|[^'\\])*')"
  r'|(?<keyword>\b(?:import|class|extends|const|final|static|late|required|return|if|else|for|in|void|int|bool|String|true|false|null|async|await|super|this|get|var|throw)\b|@override)'
  r"|(?<type>\b_?[A-Z]\w*)"
  r"|(?<number>\b(?:0x[0-9A-Fa-f]+|\d+(?:\.\d+)?)\b)",
);

/// Kodni bo'laklarga ajratib, har turiga rang beradi.
List<TextSpan> highlight(String code, ColorScheme colors) {
  final styles = {
    'comment': TextStyle(color: colors.onSurfaceVariant, fontStyle: FontStyle.italic),
    'string': TextStyle(color: colors.tertiary),
    'keyword': TextStyle(color: colors.primary, fontWeight: FontWeight.bold),
    'type': TextStyle(color: colors.secondary),
    'number': TextStyle(color: colors.error),
  };
  final spans = <TextSpan>[];
  var end = 0;
  for (final match in _token.allMatches(code)) {
    if (match.start > end) spans.add(TextSpan(text: code.substring(end, match.start)));
    final kind = styles.keys.firstWhere((name) => match.namedGroup(name) != null);
    spans.add(TextSpan(text: match[0], style: styles[kind]));
    end = match.end;
  }
  spans.add(TextSpan(text: code.substring(end)));
  return spans;
}
