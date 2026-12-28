import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';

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
}
