import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  static const _key = 'favorite_recipe_ids';
  final _prefs = SharedPreferencesAsync();

  Future<List<String>> load() async {
    return await _prefs.getStringList(_key) ?? [];
  }

  Future<void> save(List<String> ids) async {
    await _prefs.setStringList(_key, ids);
  }
}
