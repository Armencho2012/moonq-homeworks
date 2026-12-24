import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/favorites_provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';
import 'package:recipes/providers/theme_provider.dart';
import 'package:recipes/recipes_base.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final favoritesProvider = FavoritesProvider();
  final themeProvider = ThemeProvider();
  final shoppingListProvider = ShoppingListProvider();
  await shoppingListProvider.load();
  await favoritesProvider.load();
  await themeProvider.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: shoppingListProvider),
        ChangeNotifierProvider.value(value: favoritesProvider),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: const RecipesBase(),
    ),
  );
}
