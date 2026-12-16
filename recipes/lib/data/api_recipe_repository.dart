import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:recipes/data/api_request_exception.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';

class ApiRecipeRepository implements RecipeRepository {
  ApiRecipeRepository({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://dummyjson.com/recipes';
  static const _timeout = Duration(seconds: 10);

  @override
  Future<List<Recipe>> fetchRecipes() async {
    final response = await _get(Uri.parse(_baseUrl));
    final recipes = _parseRecipes(response);
    _logResult('/recipes', response.statusCode, recipes.length);
    return recipes;
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final response = await _get(Uri.parse('$_baseUrl/$id'));
    final result = Recipe.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
    _logResult('/recipes/$id', response.statusCode, 1);
    return result;
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final uri = Uri.parse('$_baseUrl/search')
        .replace(queryParameters: {'q': query});
    final response = await _get(uri);
    final recipes = _parseRecipes(response);
    _logResult(uri.path, response.statusCode, recipes.length);
    return recipes;
  }

  List<Recipe> _parseRecipes(http.Response response) {
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final items = decoded['recipes'] as List<dynamic>;
    return items
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  void _logResult(String path, int statusCode, int count) {
    debugPrint('📡 GET $path → $statusCode · $count բաղադրատոմս');
  }

  Future<http.Response> _get(Uri uri) async {
    try {
      final response = await _client.get(uri).timeout(_timeout);
      if (response.statusCode != 200) {
        throw ApiRequestException(response.statusCode);
      }
      return response;
    } on TimeoutException {
      throw const ApiRequestException(null, timeout: true);
    } on SocketException {
      throw const ApiRequestException(null, offline: true);
    } on http.ClientException {
      throw const ApiRequestException(null, offline: true);
    }
  }
}
// ignore_for_file: avoid_print
