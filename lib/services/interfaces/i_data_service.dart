import '../../models/user.dart';
import '../../models/daily_macros.dart';
import '../../models/workout.dart';

abstract class IDataService {
  Future<User> getUserProfile();
  Future<DailyMacros> getDailyMacros(DateTime date);
  Future<List<Workout>> getWorkouts();
  Future<void> logFood(Map<String, dynamic> foodData);
  Future<void> saveWorkout(Workout workout);
}
