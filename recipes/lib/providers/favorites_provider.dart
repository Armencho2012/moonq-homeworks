import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<int> _favoriteIds = {};

  int get count => _favoriteIds.length;
  Set<int> get ids => Set.unmodifiable(_favoriteIds);
  bool isFavorite(int id) => _favoriteIds.contains(id);

  void toggle(int id) {
    if (!_favoriteIds.add(id)) _favoriteIds.remove(id);
    notifyListeners();
  }
}
