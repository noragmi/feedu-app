import 'package:equatable/equatable.dart';

abstract class PerformanceState extends Equatable {
  const PerformanceState();

  @override
  List<Object?> get props => [];
}

class PerformanceInitialState extends PerformanceState {}
class PerformanceSuccessState extends PerformanceState {}

class PerformanceErrorState extends PerformanceState {
  final String message;
  const PerformanceErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

