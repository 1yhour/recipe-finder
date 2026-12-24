import 'dart:convert';

import 'package:first_mobile_app/models/category.dart';
import 'package:http/http.dart' as http;
import 'package:first_mobile_app/models/meal_summary.dart';
class MealApiService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static const _wanted = [
    'Beef',
    'Chicken',
    'Seafood',
    'Vegetarian',
    'Dessert',
    'Pasta',
  ];

  Future<List<Category>> fetchCategories() async {
    final res = await http
        .get(Uri.parse('$_baseUrl/categories.php'))
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) throw Exception('Failed to load categories');

    final list = jsonDecode(res.body)['categories'] as List;
    final all = list.map((e) => Category.fromJson(e)).toList();

    return [for (final n in _wanted) ...all.where((c) => c.name == n)];
  }

  Future<List<MealSummary>> fetchMeals(String category) async {
    final res = await http
        .get(Uri.parse('$_baseUrl/filter.php?c=$category'))
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) throw Exception('Failed to load meals');

    final list = jsonDecode(res.body)['meals'] as List? ?? [];
    return list
        .take(10)
        .map((e) => MealSummary.fromJson(e))
        .toList();
  }
}
