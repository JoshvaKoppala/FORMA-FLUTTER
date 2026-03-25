import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'logic/auth/auth_bloc.dart';
import 'logic/dashboard/dashboard_bloc.dart';
import 'logic/food/food_bloc.dart';
import 'logic/ai/ai_coach_bloc.dart';
import 'logic/workout/active_workout_bloc.dart';
import 'services/mock/mock_data_service.dart';
import 'features/navigation/main_nav_scaffold.dart';
import 'features/auth/login_screen.dart';

void main() {
  runApp(const FormaApp());
}

class FormaApp extends StatelessWidget {
  const FormaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Injecting services
    final dataService = MockDataService();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(dataService)..add(CheckAuthStatus()),
        ),
        BlocProvider(
          create: (context) => DashboardBloc(dataService)..add(LoadDashboardData(DateTime.now())),
        ),
        BlocProvider(
          create: (context) => FoodBloc(),
        ),
        BlocProvider(
          create: (context) => AiCoachBloc(),
        ),
        BlocProvider(
          create: (context) => ActiveWorkoutBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'Forma',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          // Clear the navigator stack to ensure we are at the root Login screen
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is Authenticated) {
            return const MainNavScaffold();
          } else if (state is AuthLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else {
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
