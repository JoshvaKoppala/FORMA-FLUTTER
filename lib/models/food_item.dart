import 'package:equatable/equatable.dart';

class FoodItem extends Equatable {
  final String id;
  final String name;
  final String brand;
  final double calories; // per serving
  final double protein;
  final double carbs;
  final double fats;
  final String servingSize;

  const FoodItem({
    required this.id,
    required this.name,
    this.brand = '',
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.servingSize,
  });

  @override
  List<Object?> get props => [id, name, brand, calories, protein, carbs, fats, servingSize];

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String? ?? '',
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fats: (json['fats'] as num).toDouble(),
      servingSize: json['servingSize'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
      'servingSize': servingSize,
    };
  }
}
