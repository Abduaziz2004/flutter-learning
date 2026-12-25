import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// O'rganilgan darslar. Qurilma xotirasida saqlanadi.
class Progress extends ChangeNotifier {
  Progress._(this._prefs, this._done);

  static const _key = 'done';
  final SharedPreferences _prefs;
  final Set<String> _done;

  static Future<Progress> load() async {
    final prefs = await SharedPreferences.getInstance();
    return Progress._(prefs, {...?prefs.getStringList(_key)});
  }

  bool isDone(String file) => _done.contains(file);

  void toggle(String file) {
    _done.contains(file) ? _done.remove(file) : _done.add(file);
    notifyListeners();
    _prefs.setStringList(_key, _done.toList());
  }
}
