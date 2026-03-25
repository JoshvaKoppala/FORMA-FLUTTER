import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/food_item.dart';

// Events
abstract class FoodEvent extends Equatable {
  const FoodEvent();
  @override
  List<Object> get props => [];
}

class SearchFoodRequested extends FoodEvent {
  final String query;
  const SearchFoodRequested(this.query);
  @override
  List<Object> get props => [query];
}

class LogFoodRequested extends FoodEvent {
  final FoodItem food;
  final double amount;
  const LogFoodRequested(this.food, this.amount);
  @override
  List<Object> get props => [food, amount];
}

// States
abstract class FoodState extends Equatable {
  const FoodState();
  @override
  List<Object> get props => [];
}

class FoodInitial extends FoodState {}
class FoodLoading extends FoodState {}
class FoodSearchSuccess extends FoodState {
  final List<FoodItem> results;
  const FoodSearchSuccess(this.results);
  @override
  List<Object> get props => [results];
}
class FoodError extends FoodState {
  final String message;
  const FoodError(this.message);
  @override
  List<Object> get props => [message];
}

// Bloc
class FoodBloc extends Bloc<FoodEvent, FoodState> {
  FoodBloc() : super(FoodInitial()) {
    on<SearchFoodRequested>(_onSearchFood);
    on<LogFoodRequested>(_onLogFood);
  }

  Future<void> _onSearchFood(SearchFoodRequested event, Emitter<FoodState> emit) async {
    if (event.query.length < 2) {
      emit(FoodInitial());
      return;
    }

    emit(FoodLoading());
    try {
      // Mock search results
      await Future.delayed(const Duration(milliseconds: 500));
      final mocks = [
        const FoodItem(id: '1', name: 'Chicken Breast', brand: 'Butcher Shop', calories: 165, protein: 31, carbs: 0, fats: 3.6, servingSize: '100g'),
        const FoodItem(id: '2', name: 'Greek Yogurt', brand: 'Chobani', calories: 100, protein: 18, carbs: 6, fats: 0, servingSize: '170g'),
        const FoodItem(id: '3', name: 'Sweet Potato', calories: 86, protein: 1.6, carbs: 20, fats: 0.1, servingSize: '100g'),
      ];
      
      final results = mocks.where((f) => f.name.toLowerCase().contains(event.query.toLowerCase())).toList();
      emit(FoodSearchSuccess(results));
    } catch (e) {
      emit(const FoodError('Failed to search food'));
    }
  }

  Future<void> _onLogFood(LogFoodRequested event, Emitter<FoodState> emit) async {
    emit(FoodLoading());
    // In real app, this would call ApiClient and then update DashboardBloc
    await Future.delayed(const Duration(milliseconds: 300));
    emit(FoodInitial()); // Clear search after logging
  }
}
