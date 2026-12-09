import 'package:material_ui/material_ui.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/screens/recipes_main.dart';
import 'package:recipes/widgets/loading_screen.dart';

class RecipeDetails extends StatefulWidget {
  final int id;
  const RecipeDetails({super.key, required this.id});
  @override
  State<RecipeDetails> createState() => RecipeDetailsState();
}

class RecipeDetailsState extends State<RecipeDetails> {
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
