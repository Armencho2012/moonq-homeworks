import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/favorites_provider.dart';

class FavoriteButton extends StatelessWidget {
  final int recipeId;

  const FavoriteButton({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    final favorite = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(recipeId),
    );

    return Material(
      color: Colors.white.withValues(alpha: .9),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: favorite ? 'Հեռացնել սիրելիներից' : 'Ավելացնել սիրելիներին',
        onPressed: () => context.read<FavoritesProvider>().toggle(recipeId),
        icon: Icon(
          favorite ? Icons.favorite : Icons.favorite_border,
          color: favorite ? Colors.red : Colors.black87,
        ),
      ),
    );
  }
}
