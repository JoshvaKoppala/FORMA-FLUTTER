import '../interfaces/i_data_service.dart';
import '../../models/user.dart';
import '../../models/daily_macros.dart';
import '../../models/workout.dart';

class MockDataService implements IDataService {
  @override
  Future<User> getUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const User(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
      goal: 'Build Muscle',
      activityLevel: 'Moderate',
      dailyCalorieTarget: 2500,
    );
  }

  @override
  Future<DailyMacros> getDailyMacros(DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return DailyMacros(
      date: date,
      caloriesConsumed: 1850,
      caloriesBurned: 340,
      protein: 145.0,
      carbs: 210.0,
      fats: 65.0,
      fiber: 25.0,
    );
  }

  @override
  Future<List<Workout>> getWorkouts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Workout(
        id: 'w1',
        name: 'Push Day',
        date: DateTime.now().subtract(const Duration(days: 1)),
        exercises: const [
          Exercise(
            name: 'Bench Press',
            sets: [
              WorkoutSet(reps: 10, weight: 60),
              WorkoutSet(reps: 8, weight: 70),
            ],
          ),
        ],
      ),
    ];
  }

  @override
  Future<void> logFood(Map<String, dynamic> foodData) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  Future<void> saveWorkout(Workout workout) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
