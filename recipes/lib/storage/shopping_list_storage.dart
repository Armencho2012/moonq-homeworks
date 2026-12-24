import 'package:shared_preferences/shared_preferences.dart';

class ShoppingListStorage {
  static const _key = 'Shopping List';
  final _list = SharedPreferencesAsync();

  Future<String?> load() => _list.getString(_key);

  Future<void> save(String name) => _list.setString(_key, name);
}