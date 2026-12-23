import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:recipes/data/api_request_exception.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/models/recipe.dart';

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

  @override
  Future<List<Recipe>> fetchRecipes() async {
    final url = Uri.parse(_baseUrl);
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
    final url = Uri.parse('$_baseUrl/search?q=${Uri.encodeQueryComponent(query)}');
    final data = await _getJson(url);
    final recipes = _parseRecipes(data);
    debugPrint('📡 GET ${url.path} → 200 · ${recipes.length} բաղադրատոմս');
    return recipes;
  }
}
