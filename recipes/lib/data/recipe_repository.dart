import 'package:recipes/models/recipe.dart';
import 'package:recipes/models/recipe_page.dart';

abstract interface class RecipeRepository {
  Future<List<Recipe>> fetchRecipes();
  Future<Recipe> fetchRecipeById(int id);
  Future<List<Recipe>> searchRecipes(String query);
  Future<RecipePage> fetchRecipesPage({
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  });
  Future<RecipePage> searchRecipesPage(
    String query, {
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  });
}
