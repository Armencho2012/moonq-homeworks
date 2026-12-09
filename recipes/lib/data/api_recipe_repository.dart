import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';

class ApiRecipeRepository implements RecipeRepository {
  ApiRecipeRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://dummyjson.com/recipes';
  static const _timeout = Duration(seconds: 10);

  @override
  Future<List<Recipe>> fetchRecipes() async {
    final response = await _get(Uri.parse(_baseUrl));
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final recipes = decoded['recipes'] as List<dynamic>;
    return recipes
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final response = await _get(Uri.parse('$_baseUrl/$id'));
    return Recipe.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final uri = Uri.parse('$_baseUrl/search').replace(
      queryParameters: {'q': query},
    );
    final response = await _get(uri);
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final recipes = decoded['recipes'] as List<dynamic>;
    return recipes
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<http.Response> _get(Uri uri) async {
    try {
      final response = await _client.get(uri).timeout(_timeout);
      if (response.statusCode != 200) {
        throw Exception('Request failed with status ${response.statusCode}');
      }
      return response;
    } on TimeoutException {
      throw Exception('Request timed out after 10 seconds');
    }
  }
}
