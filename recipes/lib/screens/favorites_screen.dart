import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/providers/favorites_provider.dart';
import 'package:recipes/widgets/error_view.dart';
import 'package:recipes/widgets/loading_screen.dart';
import 'package:recipes/widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  final Future<List<Recipe>> future;
  final VoidCallback onRetry;
  final String Function(Object?) errorMessage;

  const FavoritesScreen({
    super.key,
    required this.future,
    required this.onRetry,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Recipe>>(
    future: future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const LoadingScreen();
      }
      if (snapshot.hasError) {
        return ErrorView(
          message: errorMessage(snapshot.error),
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
        itemBuilder: (_, i) =>
            RecipeCard(recipe: recipes[i], heroPrefix: 'fav'),
      );
    },
  );
}
