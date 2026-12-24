import 'package:material_ui/material_ui.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/widgets/error_view.dart';
import 'package:recipes/widgets/loading_screen.dart';
import 'package:recipes/widgets/recipe_grid.dart';

class RecipesScreen extends StatelessWidget {
  final TextEditingController searchController;
  final Future<List<Recipe>> future;
  final void Function([String? query]) onSearch;
  final String Function(Object?) errorMessage;

  const RecipesScreen({
    super.key,
    required this.searchController,
    required this.future,
    required this.onSearch,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: TextField(
            controller: searchController,
            onSubmitted: onSearch,
            decoration: InputDecoration(
              hintText: 'Որոնել բաղադրատոմս',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  searchController.clear();
                  onSearch();
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Recipe>>(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LoadingScreen();
              }
              if (snapshot.hasError) {
                return ErrorView(
                  message: errorMessage(snapshot.error),
                  onRetry: () => onSearch(searchController.text),
                );
              }
              final recipes = snapshot.data ?? [];
              if (recipes.isEmpty) {
                return const Center(child: Text('Ոչինչ չի գտնվել'));
              }
              return RecipeGrid(recipes: recipes);
            },
          ),
        ),
      ],
    );
  }
}
