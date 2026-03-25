import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String goal;
  final String activityLevel;
  final int dailyCalorieTarget;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.goal,
    required this.activityLevel,
    required this.dailyCalorieTarget,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      goal: json['goal'] as String,
      activityLevel: json['activityLevel'] as String,
      dailyCalorieTarget: json['dailyCalorieTarget'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'goal': goal,
      'activityLevel': activityLevel,
      'dailyCalorieTarget': dailyCalorieTarget,
    };
  }

  @override
  List<Object?> get props => [id, name, email, goal, activityLevel, dailyCalorieTarget];
}
