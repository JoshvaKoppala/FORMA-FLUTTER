import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/workout.dart';

// Events
abstract class ActiveWorkoutEvent extends Equatable {
  const ActiveWorkoutEvent();
  @override
  List<Object> get props => [];
}

class StartWorkoutRequested extends ActiveWorkoutEvent {
  final String routineName;
  final List<Exercise> exercises;
  const StartWorkoutRequested(this.routineName, this.exercises);
  @override
  List<Object> get props => [routineName, exercises];
}

class ToggleSetCompletion extends ActiveWorkoutEvent {
  final int exerciseIndex;
  final int setIndex;
  const ToggleSetCompletion(this.exerciseIndex, this.setIndex);
  @override
  List<Object> get props => [exerciseIndex, setIndex];
}

class FinishWorkoutRequested extends ActiveWorkoutEvent {
  const FinishWorkoutRequested();
}

// State
class ActiveWorkoutState extends Equatable {
  final String routineName;
  final List<Exercise> exercises;
  final bool isFinished;
  final DateTime? startTime;

  const ActiveWorkoutState({
    this.routineName = '',
    this.exercises = const [],
    this.isFinished = false,
    this.startTime,
  });

  ActiveWorkoutState copyWith({
    String? routineName,
    List<Exercise>? exercises,
    bool? isFinished,
    DateTime? startTime,
  }) {
    return ActiveWorkoutState(
      routineName: routineName ?? this.routineName,
      exercises: exercises ?? this.exercises,
      isFinished: isFinished ?? this.isFinished,
      startTime: startTime ?? this.startTime,
    );
  }

  @override
  List<Object?> get props => [routineName, exercises, isFinished, startTime];
}

// Bloc
class ActiveWorkoutBloc extends Bloc<ActiveWorkoutEvent, ActiveWorkoutState> {
  ActiveWorkoutBloc() : super(const ActiveWorkoutState()) {
    on<StartWorkoutRequested>(_onStartWorkout);
    on<ToggleSetCompletion>(_onToggleSet);
    on<FinishWorkoutRequested>(_onFinishWorkout);
  }

  void _onStartWorkout(StartWorkoutRequested event, Emitter<ActiveWorkoutState> emit) {
    emit(ActiveWorkoutState(
      routineName: event.routineName,
      exercises: event.exercises,
      startTime: DateTime.now(),
    ));
  }

  void _onToggleSet(ToggleSetCompletion event, Emitter<ActiveWorkoutState> emit) {
    final updatedExercises = List<Exercise>.from(state.exercises);
    final exercise = updatedExercises[event.exerciseIndex];
    final updatedSets = List<WorkoutSet>.from(exercise.sets);
    
    final currentSet = updatedSets[event.setIndex];
    updatedSets[event.setIndex] = WorkoutSet(
      reps: currentSet.reps,
      weight: currentSet.weight,
      isCompleted: !currentSet.isCompleted,
    );

    updatedExercises[event.exerciseIndex] = Exercise(
      name: exercise.name,
      sets: updatedSets,
    );

    emit(state.copyWith(exercises: updatedExercises));
  }

  void _onFinishWorkout(FinishWorkoutRequested event, Emitter<ActiveWorkoutState> emit) {
    emit(state.copyWith(isFinished: true));
  }
}
