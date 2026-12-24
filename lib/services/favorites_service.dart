import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_summary.dart';

class FavoritesService extends ChangeNotifier {
  static const _key = 'favorites';
  final _prefs = SharedPreferencesAsync();
  final Map<String, MealSummary> _items = {};

  List<MealSummary> get items => _items.values.toList();
  bool isFavorite(String id) => _items.containsKey(id);

  Future<void> load() async {
    for (final raw in await _prefs.getStringList(_key) ?? <String>[]) {
      final meal = MealSummary.fromJson(jsonDecode(raw));
      _items[meal.id] = meal;
    }
    notifyListeners();
  }

  Future<void> toggle(MealSummary meal) async {
    if (_items.remove(meal.id) == null) _items[meal.id] = meal;
    notifyListeners(); // update hearts right away
    await _prefs.setStringList(_key, [
      for (final m in _items.values) jsonEncode(m.toJson()),
    ]);
  }
}

final favorites = FavoritesService(); // one shared instance
