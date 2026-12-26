import 'package:shared_preferences/shared_preferences.dart';

class ShoppingListStorage {
  static const _key = 'shopping_list_items';
  static const _legacyKey = 'Shopping List';
  final _list = SharedPreferencesAsync();

  Future<List<String>> load() async {
    final saved = await _list.getStringList(_key);
    if (saved != null) return saved;

    final legacy = await _list.getString(_legacyKey);
    return legacy == null || legacy.isEmpty
        ? []
        : legacy.split(',').map((item) => item.trim()).toList();
  }

  Future<void> save(List<String> items) => _list.setStringList(_key, items);
}
