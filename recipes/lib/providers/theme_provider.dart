import 'package:material_ui/material_ui.dart';
import 'package:recipes/storage/theme_storage.dart';

class ThemeProvider extends ChangeNotifier {
  final _storage = ThemeStorage();
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> load() async {
    final saved = await _storage.load();
    _themeMode = ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.save(mode.name);
  }
}
