import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:recipes/data/api_request_exception.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';
import 'package:recipes/models/recipe_page.dart';

class ApiRecipeRepository implements RecipeRepository {
  static const String _baseUrl = 'https://dummyjson.com/recipes';
  static const Duration _timeout = Duration(seconds: 10);

  Future<Map<String, dynamic>> _getJson(Uri url) async {
    try {
      final response = await http.get(url).timeout(_timeout);

      if (response.statusCode != 200) {
        debugPrint('📡 GET ${url.path} → ${response.statusCode}');
        throw ApiRequestException(response.statusCode);
      }

      return jsonDecode(response.body) as Map<String, dynamic>;
    } on SocketException {
      throw const ApiRequestException(null, offline: true);
    } on TimeoutException {
      throw const ApiRequestException(null, timeout: true);
    }
  }

  List<Recipe> _parseRecipes(Map<String, dynamic> data) {
    final List<dynamic> list = data['recipes'] as List<dynamic>;
    return list
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  RecipePage _parseRecipePage(Map<String, dynamic> data) {
    return RecipePage(
      recipes: _parseRecipes(data),
      total: (data['total'] as num).toInt(),
      skip: (data['skip'] as num).toInt(),
      limit: (data['limit'] as num).toInt(),
    );
  }

  @override
  Future<List<Recipe>> fetchRecipes() async {
    final url = Uri.parse('$_baseUrl?limit=100');
    final data = await _getJson(url);
    final recipes = _parseRecipes(data);
    debugPrint('📡 GET ${url.path} → 200 · ${recipes.length} բաղադրատոմս');
    return recipes;
  }

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final url = Uri.parse('$_baseUrl/$id');
    final data = await _getJson(url);
    debugPrint('📡 GET ${url.path} → 200');
    return Recipe.fromJson(data);
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final url = Uri.parse(
      '$_baseUrl/search?q=${Uri.encodeQueryComponent(query)}',
    );
    final data = await _getJson(url);
    final recipes = _parseRecipes(data);
    debugPrint('📡 GET ${url.path} → 200 · ${recipes.length} բաղադրատոմս');
    return recipes;
  }

  @override
  Future<RecipePage> fetchRecipesPage({
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  }) async {
    final params = <String, String>{'limit': '$limit', 'skip': '$skip'};
    if (sortBy != null) params['sortBy'] = sortBy;
    if (order != null) params['order'] = order;
    final url = Uri.parse(_baseUrl).replace(queryParameters: params);
    final data = await _getJson(url);
    final page = _parseRecipePage(data);
    debugPrint(
      '📡 GET ${url.path} → 200 · ${page.recipes.length} / ${page.total}',
    );
    return page;
  }

  @override
  Future<RecipePage> searchRecipesPage(
    String query, {
    int limit = 10,
    int skip = 0,
    String? sortBy,
    String? order,
  }) async {
    final params = <String, String>{
      'q': query,
      'limit': '$limit',
      'skip': '$skip',
    };
    if (sortBy != null) params['sortBy'] = sortBy;
    if (order != null) params['order'] = order;
    final url = Uri.parse('$_baseUrl/search').replace(queryParameters: params);
    final data = await _getJson(url);
    return _parseRecipePage(data);
  }
}
