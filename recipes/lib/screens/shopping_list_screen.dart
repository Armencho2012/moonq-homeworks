import 'package:flutter/widgets.dart';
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
    if (ingredients.isEmpty) {
      return const Center(child: Text('Գնումների ցուցակը դատարկ է'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        final ingredient = ingredients[index];

        return Card(
          child: ListTile(
            title: Text(ingredient),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => shoppingList.toggle(ingredient),
            ),
          ),
        );
      },
    );
  }
}
