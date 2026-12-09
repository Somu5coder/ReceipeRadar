import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/recipe.dart';

/// Error with a message that is safe to show to the user.
class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

/// Talks to TheMealDB (https://www.themealdb.com/api.php). The test key "1" is free.
class RecipeApi {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Searches recipes by name, e.g. "chicken".
  Future<List<Recipe>> searchRecipes(String query) async {
    final data = await _get(
        '$_baseUrl/search.php?s=${Uri.encodeQueryComponent(query)}');
    return _parseMeals(data);
  }

  /// Returns one random recipe (stretch goal).
  Future<Recipe?> randomRecipe() async {
    final data = await _get('$_baseUrl/random.php');
    final meals = _parseMeals(data);
    return meals.isEmpty ? null : meals.first;
  }

  /// The API sends {"meals": null} when nothing matches, so check for null.
  List<Recipe> _parseMeals(Map<String, dynamic> data) {
    final meals = data['meals'];
    if (meals == null) return [];
    return (meals as List)
        .map((m) => Recipe.fromJson(m as Map<String, dynamic>))
        .toList();
  }

  Future<Map<String, dynamic>> _get(String url) async {
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw ApiException(
            'Server error (${response.statusCode}). Please try again.');
      }
      return jsonDecode(response.body) as Map<String, dynamic>;
    } on ApiException {
      rethrow;
    } on FormatException {
      throw ApiException('Received unexpected data from the server.');
    } catch (_) {
      // No internet, timeout, DNS failure, etc.
      throw ApiException(
          'Could not reach the server. Check your internet connection.');
    }
  }
}
