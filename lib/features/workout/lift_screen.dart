import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/workout/active_workout_bloc.dart';
import '../../models/workout.dart';
import '../../core/constants/app_colors.dart';
import 'workout_execution_screen.dart';

import '../navigation/main_nav_scaffold.dart';

class LiftScreen extends StatelessWidget {
  const LiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.slateText),
          onPressed: () {
            MainNavScaffold.of(context)?.setIndex(0);
          },
        ),
        title: const Text(
          'START WORKOUT',
          style: TextStyle(
            color: AppColors.slateText,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: AppColors.slateText),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildRoutineCard(context, 'Full Body A', '45 min', 'Last: 2 days ago', [
            const Exercise(name: 'Barbell Squat', sets: [
              WorkoutSet(reps: 5, weight: 100),
              WorkoutSet(reps: 5, weight: 100),
              WorkoutSet(reps: 5, weight: 100),
            ]),
            const Exercise(name: 'Bench Press', sets: [
              WorkoutSet(reps: 5, weight: 80),
              WorkoutSet(reps: 5, weight: 80),
              WorkoutSet(reps: 5, weight: 80),
            ]),
          ]),
          _buildRoutineCard(context, 'Upper Body', '60 min', 'Last: 4 days ago', []),
          _buildRoutineCard(context, 'Lower Body', '55 min', 'Last: 6 days ago', []),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text('Create New Routine'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              side: const BorderSide(color: AppColors.outline),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primaryBlue,
        icon: const Icon(Icons.play_arrow, color: Colors.white),
        label: const Text('Start Empty Workout', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildRoutineCard(BuildContext context, String title, String duration, String lastDone, List<Exercise> exercises) {
    return GestureDetector(
      onTap: () {
        context.read<ActiveWorkoutBloc>().add(StartWorkoutRequested(title, exercises));
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WorkoutExecutionScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outline),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, size: 14, color: AppColors.secondaryText),
                      const SizedBox(width: 4),
                      Text(duration, style: const TextStyle(color: AppColors.secondaryText)),
                      const SizedBox(width: 16),
                      Text(lastDone, style: const TextStyle(color: AppColors.secondaryText)),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert),
            ),
          ],
        ),
      ),
    );
  }
}
