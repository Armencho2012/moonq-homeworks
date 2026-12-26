import 'package:recipes/models/recipe.dart';

class RecipePage {
  final List<Recipe> recipes;
  final int total;
  final int skip;
  final int limit;

  const RecipePage({
    required this.recipes,
    required this.total,
    required this.skip,
    required this.limit,
  });
}
