import 'package:material_ui/material_ui.dart';
import 'package:recipes/storage/shopping_list_storage.dart';

class ShoppingListProvider extends ChangeNotifier{
  final _storage = ShoppingListStorage();
  final Set<String>  _ingredients = {};


  List<String> get ingredients => _ingredients.toList();
  bool contains(String ingredient) => _ingredients.contains(ingredient);


  Future<void> load() async {
    final saved = await _storage.load();
    if (saved != null) {
      _ingredients.addAll(saved.split(',').where((item) => item.isNotEmpty));
    }
    notifyListeners();
  }

  Future<void> toggle(String ingredient) async{
    if(_ingredients.contains(ingredient)){
      _ingredients.remove(ingredient);
    }else{
      _ingredients.add(ingredient);
    }
    notifyListeners();
    await _storage.save(_ingredients.join(','));
  }
}
