import 'package:equatable/equatable.dart';

class Workout extends Equatable {
  final String id;
  final String name;
  final DateTime date;
  final List<Exercise> exercises;

  const Workout({
    required this.id,
    required this.name,
    required this.date,
    required this.exercises,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      name: json['name'] as String,
      date: DateTime.parse(json['date']),
      exercises: (json['exercises'] as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'date': date.toIso8601String(),
      'exercises': exercises.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [id, name, date, exercises];
}

class Exercise extends Equatable {
  final String name;
  final List<WorkoutSet> sets;

  const Exercise({
    required this.name,
    required this.sets,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      name: json['name'] as String,
      sets: (json['sets'] as List)
          .map((e) => WorkoutSet.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sets': sets.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [name, sets];
}

class WorkoutSet extends Equatable {
  final int reps;
  final double weight;
  final bool isCompleted;

  const WorkoutSet({
    required this.reps,
    required this.weight,
    this.isCompleted = false,
  });

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      reps: json['reps'] as int,
      weight: (json['weight'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reps': reps,
      'weight': weight,
      'isCompleted': isCompleted,
    };
  }

  @override
  List<Object?> get props => [reps, weight, isCompleted];
}
