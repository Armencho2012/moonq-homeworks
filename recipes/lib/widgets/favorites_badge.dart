import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/favorites_provider.dart';

class FavoritesBadge extends StatelessWidget {
  const FavoritesBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<FavoritesProvider, int>(
      (provider) => provider.count,
    );
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: const Icon(Icons.favorite),
    );
  }
}
