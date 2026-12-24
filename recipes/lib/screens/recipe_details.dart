import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/providers/favorites_provider.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;
  final String? heroTag;
  const RecipeDetails({super.key, required this.recipe, this.heroTag});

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
                tag: heroTag ?? 'recipe_${recipe.id}',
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
                _buildChip(Icons.public, recipe.cuisine),
                _buildChip(Icons.signal_cellular_alt, recipe.difficulty),
                _buildChip(Icons.schedule, '${recipe.cookTimeMinutes} րոպե'),
                _buildChip(Icons.star, recipe.rating.toStringAsFixed(1)),
              ],
            ),
          ),
          _buildSectionTitle(context, 'Բաղադրիչներ'),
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
          _buildSectionTitle(context, 'Պատրաստման քայլեր'),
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

  Widget _buildChip(IconData icon, String label) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
