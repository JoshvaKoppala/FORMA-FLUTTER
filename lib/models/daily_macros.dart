import 'package:equatable/equatable.dart';

class DailyMacros extends Equatable {
  final DateTime date;
  final int caloriesConsumed;
  final int caloriesBurned;
  final double protein;
  final double carbs;
  final double fats;
  final double fiber;

  const DailyMacros({
    required this.date,
    required this.caloriesConsumed,
    required this.caloriesBurned,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.fiber,
  });

  int caloriesRemaining(int target) => target - caloriesConsumed + caloriesBurned;

  factory DailyMacros.fromJson(Map<String, dynamic> json) {
    return DailyMacros(
      date: DateTime.parse(json['date']),
      caloriesConsumed: json['caloriesConsumed'] as int,
      caloriesBurned: json['caloriesBurned'] as int,
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fats: (json['fats'] as num).toDouble(),
      fiber: (json['fiber'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'caloriesConsumed': caloriesConsumed,
      'caloriesBurned': caloriesBurned,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
      'fiber': fiber,
    };
  }

  @override
  List<Object?> get props => [date, caloriesConsumed, caloriesBurned, protein, carbs, fats, fiber];
}
