import 'package:material_ui/material_ui.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/widgets/favorite_button.dart';
import 'package:recipes/screens/recipe_details.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final String heroPrefix;
  const RecipeCard({
    super.key,
    required this.recipe,
    this.heroPrefix = 'recipe',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeDetails(
              recipe: recipe,
              heroTag: '${heroPrefix}_${recipe.id}',
            ),
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: '${heroPrefix}_${recipe.id}',
              child: Image.network(
                recipe.image,
                cacheWidth: 480,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const ColoredBox(
                  color: Color(0xffeeeeee),
                  child: Icon(Icons.restaurant, size: 48),
                ),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                  stops: [0.45, 1],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 52,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '⭐ ${recipe.rating.toStringAsFixed(1)}  ·  ${recipe.cookTimeMinutes} րոպե',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: FavoriteButton(recipeId: recipe.id),
            ),
          ],
        ),
      ),
    );
  }
}
