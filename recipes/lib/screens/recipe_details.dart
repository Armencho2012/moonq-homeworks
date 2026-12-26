import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/providers/favorites_provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';
import 'package:recipes/screens/cooking_screen.dart';
import 'package:recipes/widgets/add_button.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;
  final String? heroTag;

  const RecipeDetails({super.key, required this.recipe, this.heroTag});

  @override
  Widget build(BuildContext context) {
    final favorite = context.select<FavoritesProvider, bool>(
      (p) => p.isFavorite(recipe.id),
    );
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: colors.surface.withValues(alpha: 0.85),
                child: BackButton(color: colors.onSurface),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  backgroundColor: colors.surface.withValues(alpha: 0.85),
                  child: IconButton(
                    tooltip: favorite
                        ? 'Հեռացնել սիրելիներից'
                        : 'Ավելացնել սիրելիներին',
                    onPressed: () =>
                        context.read<FavoritesProvider>().toggle(recipe.id),
                    icon: Icon(
                      favorite ? Icons.favorite : Icons.favorite_border,
                      color: favorite ? Colors.red : colors.onSurface,
                    ),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: heroTag ?? 'recipe_${recipe.id}',
                    child: Image.network(
                      recipe.image,
                      cacheWidth: 900,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => ColoredBox(
                        color: colors.surfaceContainerHighest,
                        child: const Icon(Icons.restaurant, size: 64),
                      ),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black54,
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black45,
                        ],
                        stops: [0.0, 0.25, 0.7, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _infoChip(Icons.public, recipe.cuisine),
                      _infoChip(Icons.signal_cellular_alt, recipe.difficulty),
                      _infoChip(
                        Icons.schedule,
                        '${recipe.cookTimeMinutes} րոպե',
                      ),
                      _infoChip(Icons.star, recipe.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('Բաղադրիչներ', style: textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await context.read<ShoppingListProvider>().addAll(
                          recipe.ingredients,
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Բոլոր բաղադրիչները ավելացվել են'),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.playlist_add),
                      label: const Text('Ավելացնել բոլորը'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: [
                        for (final item in recipe.ingredients)
                          ListTile(
                            dense: true,
                            leading: Icon(
                              Icons.check_circle_outline,
                              color: colors.primary,
                              size: 20,
                            ),
                            trailing: AddButton(ingredient: item),
                            title: Text(item),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Պատրաստման քայլեր', style: textTheme.titleLarge),
                  const SizedBox(height: 10),
                  if (recipe.instructions.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CookingScreen(
                                  recipeName: recipe.name,
                                  instructions: recipe.instructions,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.restaurant),
                          label: const Text('Սկսել պատրաստել'),
                        ),
                      ),
                    ),
                  ...recipe.instructions.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: colors.primaryContainer,
                            foregroundColor: colors.onPrimaryContainer,
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                entry.value,
                                style: textTheme.bodyMedium?.copyWith(
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
