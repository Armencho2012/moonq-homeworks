import 'package:flutter/foundation.dart';
import 'package:recipes/providers/favorites_storage.dart';

class FavoritesProvider extends ChangeNotifier {
  final _storage = FavoritesStorage();
  final Set<int> _favoriteIds = {};

  int get count => _favoriteIds.length;
  Set<int> get ids => Set.unmodifiable(_favoriteIds);
  bool isFavorite(int id) => _favoriteIds.contains(id);

  Future<void> load() async {
    final savedIds = await _storage.load();
    _favoriteIds.addAll(savedIds.map(int.parse));
    notifyListeners();
  }

  Future<void> toggle(int id) async {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();

    final idsAsStrings = _favoriteIds.map((id) => id.toString()).toList();
    await _storage.save(idsAsStrings);
  }
}