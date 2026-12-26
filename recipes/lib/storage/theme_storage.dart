import 'package:shared_preferences/shared_preferences.dart';

class ThemeStorage {
  static const _key = 'theme_mode';
  final _prefs = SharedPreferencesAsync();

  Future<String?> load() => _prefs.getString(_key);

  Future<void> save(String name) => _prefs.setString(_key, name);
}
