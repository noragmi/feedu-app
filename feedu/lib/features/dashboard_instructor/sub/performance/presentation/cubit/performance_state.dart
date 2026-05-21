import 'package:equatable/equatable.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';

abstract class PerformanceState extends Equatable {
  const PerformanceState();

  @override
  List<Object?> get props => [];
}

class PerformanceInitialState extends PerformanceState {}

class PerformanceLoadingState extends PerformanceState {}

class PerformanceSuccessState extends PerformanceState {
  final List<PerformanceEntity> students;
  final num totalGrades;
  final int studentsCount;
  final double averageGrade;
  final num highestGrade;
  final num lowestGrade;

  const PerformanceSuccessState({
    required this.students,
    required this.totalGrades,
    required this.studentsCount,
    required this.averageGrade,
    required this.highestGrade,
    required this.lowestGrade,
  });

  @override
  List<Object?> get props => [
        students,
        totalGrades,
        studentsCount,
        averageGrade,
        highestGrade,
        lowestGrade,
      ];
}

class PerformanceEmptyState extends PerformanceState {
  final String message;

  const PerformanceEmptyState({
    this.message = 'No performance data found',
  });

  @override
  List<Object?> get props => [message];
}

class PerformanceErrorState extends PerformanceState {
  final String message;

  const PerformanceErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}