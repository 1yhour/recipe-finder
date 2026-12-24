import 'package:material_ui/material_ui.dart';

class MealSummary {
  final String id;
  final String name;
  final String imageUrl;

  MealSummary({required this.id, required this.name, required this.imageUrl});

  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      imageUrl: json['strMealThumb'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': imageUrl,
    };
  }
}