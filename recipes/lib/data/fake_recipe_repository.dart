import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/models/recipe_page.dart';

class FakeRecipeRepository implements RecipeRepository {
  final List<Recipe> _recipes = const [
    Recipe(
      id: 1,
      name: 'Dolma',
      cuisine: 'Armenian',
      cookTimeMinutes: 90,
      difficulty: 'Medium',
      rating: 4.8,
      image: '',
      ingredients: ['Grape leaves', 'Minced meat', 'Rice'],
      instructions: [
        'Prepare the filling',
        'Wrap the leaves',
        'Cook until ready',
      ],
    ),
    Recipe(
      id: 2,
      name: 'Margherita Pizza',
      cuisine: 'Italian',
      cookTimeMinutes: 40,
      difficulty: 'Easy',
      rating: 4.5,
      image: '',
      ingredients: ['Dough', 'Tomatoes', 'Mozzarella'],
      instructions: ['Prepare the dough', 'Add toppings', 'Bake the pizza'],
    ),
  ];

  @override
  Future<List<Recipe>> fetchRecipes() async => _recipes;

  @override
  Future<Recipe> fetchRecipeById(int id) async =>
      _recipes.firstWhere((recipe) => recipe.id == id);

  @override
  Future<List<Recipe>> searchRecipes(String query) async => _recipes
      .where(
        (recipe) => recipe.name.toLowerCase().contains(query.toLowerCase()),
      )
      .toList();

  @override
  Future<RecipePage> fetchRecipesPage({
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  }) async => RecipePage(
    recipes: _recipes,
    total: _recipes.length,
    skip: skip,
    limit: limit,
  );

  @override
  Future<RecipePage> searchRecipesPage(
    String query, {
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  }) async {
    final recipes = await searchRecipes(query);
    return RecipePage(
      recipes: recipes,
      total: recipes.length,
      skip: skip,
      limit: limit,
    );
  }
}
