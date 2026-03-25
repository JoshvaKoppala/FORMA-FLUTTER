import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/workout/active_workout_bloc.dart';
import '../../core/constants/app_colors.dart';

class WorkoutExecutionScreen extends StatelessWidget {
  const WorkoutExecutionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActiveWorkoutBloc, ActiveWorkoutState>(
      listener: (context, state) {
        if (state.isFinished) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Workout Saved! Great session.')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.close, color: AppColors.slateText),
              onPressed: () => _confirmExit(context),
            ),
            title: Text(
              state.routineName.toUpperCase(),
              style: const TextStyle(color: AppColors.slateText, fontWeight: FontWeight.w900, fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  context.read<ActiveWorkoutBloc>().add(const FinishWorkoutRequested());
                },
                child: const Text('FINISH', style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.w900)),
              ),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: state.exercises.length,
            itemBuilder: (context, exerciseIndex) {
              final exercise = state.exercises[exerciseIndex];
              return Container(
                margin: const EdgeInsets.only(bottom: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.surfaceContainer),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name.toUpperCase(),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.slateText),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(exercise.sets.length, (setIndex) {
                      final set = exercise.sets[setIndex];
                      return _buildSetRow(context, exerciseIndex, setIndex, set);
                    }),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildSetRow(BuildContext context, int exerciseIndex, int setIndex, dynamic set) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${setIndex + 1}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.secondaryText),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text('${set.weight} kg', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(child: Text('${set.reps} reps', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold))),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () {
              context.read<ActiveWorkoutBloc>().add(ToggleSetCompletion(exerciseIndex, setIndex));
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: set.isCompleted ? AppColors.primaryBlue : AppColors.surfaceContainer.withOpacity(0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.check,
                size: 20,
                color: set.isCompleted ? Colors.white : AppColors.outline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmExit(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('End Workout?', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to exit? Your progress for this session will not be saved.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL', style: TextStyle(color: AppColors.secondaryText))),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close screen
            },
            child: const Text('EXIT', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
