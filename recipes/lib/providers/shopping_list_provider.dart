import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:recipes/storage/shopping_list_storage.dart';

class ShoppingListProvider extends ChangeNotifier {
  final _storage = ShoppingListStorage();
  final Map<String, bool> _ingredients = {};

  List<String> get ingredients => [
    ..._ingredients.entries
        .where((entry) => !entry.value)
        .map((entry) => entry.key),
    ..._ingredients.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key),
  ];
  int get unpurchasedCount =>
      _ingredients.values.where((isPurchased) => !isPurchased).length;
  bool contains(String ingredient) => _ingredients.containsKey(ingredient);
  bool isPurchased(String ingredient) => _ingredients[ingredient] ?? false;

  Future<void> load() async {
    final saved = await _storage.load();
    _ingredients.clear();
    for (final item in saved) {
      try {
        final data = jsonDecode(item) as Map<String, dynamic>;
        final name = data['name'] as String?;
        if (name != null && name.isNotEmpty) {
          _ingredients[name] = data['purchased'] == true;
        }
      } catch (_) {
        final trimmed = item.trim();
        if (trimmed.isNotEmpty) {
          _ingredients.putIfAbsent(trimmed, () => false);
        }
      }
    }
    notifyListeners();
  }

  Future<void> toggle(String ingredient) async {
    if (_ingredients.containsKey(ingredient)) {
      _ingredients.remove(ingredient);
    } else {
      _ingredients[ingredient] = false;
    }
    notifyListeners();
    await _save();
  }

  Future<void> add(String ingredient) async {
    if (_ingredients.containsKey(ingredient)) return;
    _ingredients[ingredient] = false;
    notifyListeners();
    await _save();
  }

  Future<void> addAll(List<String> newIngredients) async {
    var changed = false;
    for (final ingredient in newIngredients) {
      if (ingredient.isNotEmpty && !_ingredients.containsKey(ingredient)) {
        _ingredients[ingredient] = false;
        changed = true;
      }
    }
    if (!changed) return;
    notifyListeners();
    await _save();
  }

  Future<void> togglePurchased(String ingredient) async {
    if (!_ingredients.containsKey(ingredient)) return;
    _ingredients[ingredient] = !(_ingredients[ingredient] ?? false);
    notifyListeners();
    await _save();
  }

  Future<void> remove(String ingredient) async {
    _ingredients.remove(ingredient);
    notifyListeners();
    await _save();
  }

  Future<void> restoreAt(int index, String ingredient, bool isPurchased) async {
    if (_ingredients.containsKey(ingredient)) return;
    final entries = _ingredients.entries.toList();
    _ingredients.clear();
    for (var i = 0; i <= entries.length; i++) {
      if (i == index) {
        _ingredients[ingredient] = isPurchased;
      }
      if (i < entries.length) {
        final entry = entries[i];
        _ingredients[entry.key] = entry.value;
      }
    }
    notifyListeners();
    await _save();
  }

  Future<void> clearPurchased() async {
    _ingredients.removeWhere((_, isPurchased) => isPurchased);
    notifyListeners();
    await _save();
  }

  Future<void> _save() {
    final items = _ingredients.entries
        .map(
          (entry) => jsonEncode({'name': entry.key, 'purchased': entry.value}),
        )
        .toList();
    return _storage.save(items);
  }
}
