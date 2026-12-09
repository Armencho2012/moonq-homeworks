import 'package:material_ui/material_ui.dart';
import 'package:recipes/data/api_recipe_repository.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/widgets/loading_screen.dart';

// Fake/API աղբյուրը փոխելու համար փոխեք միայն այս տողը։
final RecipeRepository recipeRepository = ApiRecipeRepository();

class RecipesMain extends StatefulWidget {
  const RecipesMain({super.key});
  @override
  State<RecipesMain> createState() => _RecipesMainState();
}

class _RecipesMainState extends State<RecipesMain> {
  final RecipeRepository _repository = recipeRepository;
  final _search = TextEditingController();
  late Future<List<Recipe>> _future;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _future = _repository.fetchRecipes();
  }

  void _load([String? q]) {
    final future = q == null || q.isEmpty
        ? _repository.fetchRecipes()
        : _repository.searchRecipes(q);
    setState(() {
      _future = future;
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Recipes')),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _search,
            onSubmitted: _load,
            decoration: InputDecoration(
              labelText: 'Որոնել',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => _load(_search.text),
              ),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Recipe>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: LoadingScreen());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Չհաջողվեց բեռնել բաղադրատոմսերը'),
                      TextButton(
                        onPressed: _load,
                        child: const Text('Կրկին փորձել'),
                      ),
                    ],
                  ),
                );
              }
              final recipes = snapshot.data ?? [];
              if (recipes.isEmpty) {
                return const Center(child: Text('Ոչինչ չի գտնվել'));
              }
              return ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final recipe = recipes[index];
                  return Card(
                    child: ListTile(
                      leading: Image.network(
                        recipe.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const Icon(Icons.restaurant),
                      ),
                      title: Text(recipe.name),
                      subtitle: Text(
                        '${recipe.cuisine} • ${recipe.cookTimeMinutes} րոպե',
                      ),
                      trailing: Text('⭐ ${recipe.rating.toStringAsFixed(1)}'),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeDetails(id: recipe.id),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    ),
  );
}

class RecipeDetails extends StatefulWidget {
  final int id;
  const RecipeDetails({super.key, required this.id});
  @override
  State<RecipeDetails> createState() => _RecipeDetailsState();
}

class _RecipeDetailsState extends State<RecipeDetails> {
  late Future<Recipe> _future;
  @override
  void initState() {
    super.initState();
    _future = recipeRepository.fetchRecipeById(widget.id);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Recipe details')),
    body: FutureBuilder<Recipe>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: LoadingScreen());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Սխալ: ${snapshot.error}'));
        }
        final recipe = snapshot.data;
        if (recipe == null) {
          return const Center(child: Text('Բաղադրատոմսը չի գտնվել'));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Image.network(
              recipe.image,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox(
                height: 220,
                child: Icon(Icons.restaurant, size: 64),
              ),
            ),
            Text(
              recipe.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('⭐ ${recipe.rating}'),
            const Text(
              'Բաղադրիչներ',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ...recipe.ingredients.map((item) => Text('• $item')),
            const Text(
              'Պատրաստման քայլեր',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ...recipe.instructions.asMap().entries.map(
              (item) => Text('${item.key + 1}. ${item.value}'),
            ),
          ],
        );
      },
    ),
  );
}
