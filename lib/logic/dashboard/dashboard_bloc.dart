import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/daily_macros.dart';
import '../../services/interfaces/i_data_service.dart';

// Events
abstract class DashboardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadDashboardData extends DashboardEvent {
  final DateTime date;
  LoadDashboardData(this.date);
  @override
  List<Object?> get props => [date];
}

class RefreshDashboard extends DashboardEvent {
  final DateTime date;
  RefreshDashboard(this.date);
  @override
  List<Object?> get props => [date];
}

// States
abstract class DashboardState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}
class DashboardLoading extends DashboardState {}
class DashboardLoaded extends DashboardState {
  final DailyMacros macros;
  DashboardLoaded(this.macros);
  @override
  List<Object?> get props => [macros];
}
class DashboardError extends DashboardState {
  final String message;
  DashboardError(this.message);
  @override
  List<Object?> get props => [message];
}

// Bloc
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final IDataService _dataService;

  DashboardBloc(this._dataService) : super(DashboardInitial()) {
    on<LoadDashboardData>((event, emit) async {
      emit(DashboardLoading());
      try {
        final macros = await _dataService.getDailyMacros(event.date);
        emit(DashboardLoaded(macros));
      } catch (e) {
        emit(DashboardError('Failed to load dashboard data'));
      }
    });

    on<RefreshDashboard>((event, emit) async {
      try {
        final macros = await _dataService.getDailyMacros(event.date);
        emit(DashboardLoaded(macros));
      } catch (e) {
        // Keep previous state or emit error
      }
    });
  }
}
