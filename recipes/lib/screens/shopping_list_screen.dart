import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipes/providers/shopping_list_provider.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  @override
  Widget build(BuildContext context) {
    final shoppingList = context.watch<ShoppingListProvider>();
    final ingredients = shoppingList.ingredients;
    final colors = Theme.of(context).colorScheme;

    if (ingredients.isEmpty) {
      return const Center(child: Text('Գնումների ցուցակը դատարկ է'));
    }

    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextButton.icon(
              onPressed: shoppingList.clearPurchased,
              icon: const Icon(Icons.cleaning_services_outlined),
              label: const Text('Մաքրել գնվածները'),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: ingredients.length,
            itemBuilder: (context, index) {
              final ingredient = ingredients[index];
              final isPurchased = shoppingList.isPurchased(ingredient);

              return Dismissible(
                key: ValueKey(ingredient),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: colors.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.delete, color: colors.onErrorContainer),
                ),
                onDismissed: (_) async {
                  await shoppingList.remove(ingredient);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$ingredient հեռացվեց'),
                      action: SnackBarAction(
                        label: 'Չեղարկել',
                        onPressed: () => shoppingList.restoreAt(
                          index,
                          ingredient,
                          isPurchased,
                        ),
                      ),
                    ),
                  );
                },
                child: Card(
                  child: CheckboxListTile(
                    value: isPurchased,
                    onChanged: (_) => shoppingList.togglePurchased(ingredient),
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      ingredient,
                      style: isPurchased
                          ? TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: colors.onSurfaceVariant,
                            )
                          : null,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
