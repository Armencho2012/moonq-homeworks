import 'package:material_ui/material_ui.dart';
import 'package:recipes/data/api_recipe_repository.dart';
import 'package:recipes/data/api_request_exception.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/screens/favorites_screen.dart';
import 'package:recipes/screens/recipes_screen.dart';
import 'package:recipes/screens/settings_screen.dart';
import 'package:recipes/screens/shopping_list_screen.dart';
import 'package:recipes/widgets/favorites_badge.dart';
import 'package:recipes/widgets/shopping_list_badge.dart';

final RecipeRepository recipeRepository = ApiRecipeRepository();

class RecipesMain extends StatefulWidget {
  const RecipesMain({super.key});
  @override
  State<RecipesMain> createState() => _RecipesMainState();
}

class _RecipesMainState extends State<RecipesMain> {
  final _search = TextEditingController();
  late Future<List<Recipe>> _future;
  int _tab = 0;
  String? _sortBy;
  String? _sortOrder;
  @override
  void initState() {
    super.initState();
    _future = recipeRepository.fetchRecipes();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _load([String? q]) => setState(() {
    _future = q == null || q.isEmpty
        ? recipeRepository.fetchRecipes()
        : recipeRepository.searchRecipes(q);
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tab == 0
              ? 'Բաղադրատոմսեր'
              : _tab == 1
              ? 'Սիրելիներ'
              : _tab == 2
              ? 'Կարգավորումներ'
              : 'Գնումներ',
        ),
        actions: _tab == 0
            ? [
                PopupMenuButton<String>(
                  tooltip: 'Դասավորել',
                  icon: const Icon(Icons.sort),
                  onSelected: (value) {
                    setState(() {
                      final sort = switch (value) {
                        'rating' => ('rating', 'desc'),
                        'time' => ('cookTimeMinutes', 'asc'),
                        'name' => ('name', 'asc'),
                        _ => (null, null),
                      };
                      _sortBy = sort.$1;
                      _sortOrder = sort.$2;
                    });
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'rating',
                      child: Text('Ըստ գնահատականի'),
                    ),
                    PopupMenuItem(value: 'time', child: Text('Ըստ ժամանակի')),
                    PopupMenuItem(value: 'name', child: Text('Ըստ անվան')),
                  ],
                ),
              ]
            : null,
      ),
      body: IndexedStack(
        index: _tab,
        children: [
          RecipesScreen(
            searchController: _search,
            repository: recipeRepository,
            onSearch: _load,
            errorMessage: _errorMessage,
            sortBy: _sortBy,
            sortOrder: _sortOrder,
          ),
          FavoritesScreen(
            future: _future,
            onRetry: () => _load(_search.text),
            errorMessage: _errorMessage,
          ),
          SettingsScreen(),
          ShoppingListScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(fontSize: 10, color: Colors.white),
        ),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Բաղադրատոմսեր',
          ),
          NavigationDestination(
            icon: const FavoritesBadge(),
            label: 'Սիրելիներ',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Կարգավորումներ',
          ),
          NavigationDestination(
            icon: const ShoppingListBadge(),
            label: 'Գնումներ',
          ),
        ],
      ),
    );
  }
}

String _errorMessage(Object? error) {
  if (error is ApiRequestException) {
    if (error.timeout) {
      return 'Սերվերը չի պատասխանում';
    }
    if (error.offline) {
      return 'Ստուգեք ինտերնետ կապը';
    }
    if (error.statusCode == 404) {
      return 'Բաղադրատոմսը չի գտնվել';
    }
    return 'Սերվերի սխալ, փորձեք ավելի ուշ';
  }
  final text = error.toString().toLowerCase();
  if (text.contains('timeout')) {
    return 'Սերվերը չի պատասխանում';
  }
  if (text.contains('404')) {
    return 'Բաղադրատոմսը չի գտնվել';
  }
  if (text.contains('socketexception') ||
      text.contains('clientexception') ||
      text.contains('network')) {
    return 'Ստուգեք ինտերնետ կապը';
  }
  return 'Սերվերի սխալ, փորձեք ավելի ուշ';
}
