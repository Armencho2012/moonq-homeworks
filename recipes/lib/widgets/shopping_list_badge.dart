import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';

class ShoppingListBadge extends StatelessWidget {
  const ShoppingListBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<ShoppingListProvider, int>(
      (provider) => provider.unpurchasedCount,
    );
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: const Icon(Icons.shopping_bag),
    );
  }
}
