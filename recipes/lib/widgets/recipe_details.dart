import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/providers/favorites_provider.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetails({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final favorite = context.select<FavoritesProvider, bool>(
      (p) => p.isFavorite(recipe.id),
    );
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                recipe.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Hero(
                tag: 'recipe_${recipe.id}',
                child: Image.network(
                  recipe.image,
                  cacheWidth: 900,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const ColoredBox(
                    color: Color(0xffeeeeee),
                    child: Icon(Icons.restaurant, size: 64),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                tooltip: favorite
                    ? 'Հեռացնել սիրելիներից'
                    : 'Ավելացնել սիրելիներին',
                onPressed: () =>
                    context.read<FavoritesProvider>().toggle(recipe.id),
                icon: Icon(
                  favorite ? Icons.favorite : Icons.favorite_border,
                  color: favorite ? Colors.red : null,
                ),
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate([
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Text(
              recipe.name,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.public, size: 18),
                  label: Text(recipe.cuisine),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  avatar: const Icon(Icons.signal_cellular_alt, size: 18),
                  label: Text(recipe.difficulty),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  avatar: const Icon(Icons.schedule, size: 18),
                  label: Text('${recipe.cookTimeMinutes} րոպե'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  avatar: const Icon(Icons.star, size: 18),
                  label: Text(recipe.rating.toStringAsFixed(1)),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            child: Text(
              'Բաղադրիչներ',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...recipe.ingredients.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.circle, size: 8, color: Colors.green),
                  const SizedBox(width: 12),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              'Պատրաստման քայլեր',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...recipe.instructions.asMap().entries.map(
            (entry) => ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              leading: CircleAvatar(child: Text('${entry.key + 1}')),
              title: Text(entry.value),
            ),
          ),
          const SizedBox(height: 24),
        ]),
          ),
        ],
      ),
    );
  }
}
