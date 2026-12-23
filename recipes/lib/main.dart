import 'package:material_ui/material_ui.dart';
import 'package:recipes/recipes_base.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/favorites_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoritesProvider()..load(),
      child: const RecipesBase(),
    ),
  );
}