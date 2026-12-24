import 'package:material_ui/material_ui.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/widgets/recipe_card.dart';

class RecipeGrid extends StatelessWidget {
  final List<Recipe> recipes;
  final String heroPrefix;

  const RecipeGrid({
    super.key,
    required this.recipes,
    this.heroPrefix = 'recipe',
  });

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
    itemBuilder: (_, i) => RecipeCard(
      recipe: recipes[i],
      heroPrefix: heroPrefix,
    ),
  );
}
