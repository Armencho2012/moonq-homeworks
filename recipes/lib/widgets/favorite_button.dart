import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/favorites_provider.dart';

class FavoriteButton extends StatefulWidget {
  final int recipeId;

  const FavoriteButton({super.key, required this.recipeId});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  double _scale = 1.0;

  Future<void> _onPressed(BuildContext context, bool wasFavorite) async {
    setState(() => _scale = 1.3);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() => _scale = 1.0);
      }
    });

    final provider = context.read<FavoritesProvider>();
    await provider.toggle(widget.recipeId);

    if (wasFavorite && context.mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Հանվեց սիրելիներից'),
          action: SnackBarAction(
            label: 'Չեղարկել',
            onPressed: () => provider.toggle(widget.recipeId),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favorite = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(widget.recipeId),
    );

    return Material(
      color: Colors.white.withValues(alpha: .9),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: favorite ? 'Հեռացնել սիրելիներից' : 'Ավելացնել սիրելիներին',
        onPressed: () => _onPressed(context, favorite),
        icon: AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 150),
          child: Icon(
            favorite ? Icons.favorite : Icons.favorite_border,
            color: favorite ? Colors.red : Colors.black87,
          ),
        ),
      ),
    );
  }
}
