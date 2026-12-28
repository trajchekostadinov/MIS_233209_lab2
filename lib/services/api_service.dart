import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class ApiService {
  static const _base = 'www.themealdb.com';

  Future<Map<String, dynamic>> _get(String file,
      [Map<String, String>? query]) async {
    final uri = Uri.https(_base, '/api/json/v1/1/$file', query);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    return jsonDecode(response.body);
  }

  Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    return (data['categories'] as List)
        .map((e) => Category.fromJson(e))
        .toList();
  }

  Future<List<Meal>> getMeals(String category) async {
    final data = await _get('filter.php', {'c': category});
    return ((data['meals'] ?? []) as List)
        .map((e) => Meal.fromJson(e))
        .toList();
  }

  // search.php пребарува низ сите јадења, па филтрираме по категорија.
  Future<List<Meal>> searchMeals(String text, String category) async {
    final data = await _get('search.php', {'s': text});
    return ((data['meals'] ?? []) as List)
        .where((e) => e['strCategory'] == category)
        .map((e) => Meal.fromJson(e))
        .toList();
  }

  Future<Recipe> getRecipe(String id) async {
    final data = await _get('lookup.php', {'i': id});
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> getRandomRecipe() async {
    final data = await _get('random.php');
    return Recipe.fromJson(data['meals'][0]);
  }
}
