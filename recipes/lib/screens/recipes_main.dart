import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/data/api_recipe_repository.dart';
import 'package:recipes/data/api_request_exception.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/providers/favorites_provider.dart';
import 'package:recipes/widgets/error_view.dart';
import 'package:recipes/widgets/loading_screen.dart';
import 'package:recipes/widgets/recipe_card.dart';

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
      appBar: AppBar(title: Text(_tab == 0 ? 'Բաղադրատոմսեր' : 'Սիրելիներ')),
      body: IndexedStack(
        index: _tab,
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _search,
                  onSubmitted: _load,
                  decoration: InputDecoration(
                    hintText: 'Որոնել բաղադրատոմս',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _search.clear();
                        _load();
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Recipe>>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const LoadingScreen();
                    }
                    if (snapshot.hasError) {
                      return ErrorView(
                        message: _errorMessage(snapshot.error),
                        onRetry: () => _load(_search.text),
                      );
                    }
                    final recipes = snapshot.data ?? [];
                    if (recipes.isEmpty) {
                      return const Center(child: Text('Ոչինչ չի գտնվել'));
                    }
                    return _RecipeGrid(recipes: recipes);
                  },
                ),
              ),
            ],
          ),
          _FavoritesTab(future: _future, onRetry: () => _load(_search.text)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Բաղադրատոմսեր',
          ),
          NavigationDestination(
            icon: const _FavoritesBadge(),
            label: 'Սիրելիներ',
          ),
        ],
      ),
    );
  }
}

class _FavoritesBadge extends StatelessWidget {
  const _FavoritesBadge();

  @override
  Widget build(BuildContext context) {
    final count = context.select<FavoritesProvider, int>(
      (provider) => provider.count,
    );
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: const Icon(Icons.favorite),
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

class _RecipeGrid extends StatelessWidget {
  final List<Recipe> recipes;
  const _RecipeGrid({required this.recipes});
  @override
  Widget build(BuildContext context) => GridView.builder(
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: .78,
    ),
    itemCount: recipes.length,
    itemBuilder: (_, i) => RecipeCard(recipe: recipes[i]),
  );
}

class _FavoritesTab extends StatelessWidget {
  final Future<List<Recipe>> future;
  final VoidCallback onRetry;
  const _FavoritesTab({required this.future, required this.onRetry});
  @override
  Widget build(BuildContext context) => FutureBuilder<List<Recipe>>(
    future: future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const LoadingScreen();
      }
      if (snapshot.hasError) {
        return ErrorView(
          message: _errorMessage(snapshot.error),
          onRetry: onRetry,
        );
      }
      final ids = context.watch<FavoritesProvider>().ids;
      final recipes = (snapshot.data ?? [])
          .where((r) => ids.contains(r.id))
          .toList();
      if (recipes.isEmpty) {
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.favorite_border, size: 84, color: Colors.grey),
              SizedBox(height: 12),
              Text('Դեռ սիրելի չկա', style: TextStyle(fontSize: 20)),
            ],
          ),
        );
      }
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: .78,
        ),
        itemCount: recipes.length,
        itemBuilder: (_, i) => RecipeCard(recipe: recipes[i]),
      );
    },
  );
}
