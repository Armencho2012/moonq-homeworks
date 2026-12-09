import 'package:recipes/models/recipe.dart';

abstract interface class RecipeRepository {
  Future<List<Recipe>> fetchRecipes();
  Future<Recipe> fetchRecipeById(int id);
  Future<List<Recipe>> searchRecipes(String query);
}
