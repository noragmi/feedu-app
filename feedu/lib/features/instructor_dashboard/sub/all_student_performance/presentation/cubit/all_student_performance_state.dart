import 'package:equatable/equatable.dart';

abstract class AllStudentPerformanceState extends Equatable {
  const AllStudentPerformanceState();

  @override
  List<Object?> get props => [];
}

class AllStudentPerformanceInitialState extends AllStudentPerformanceState {}
class AllStudentPerformanceSuccessState extends AllStudentPerformanceState {

  
}
class AllStudentPerformanceLadingState extends AllStudentPerformanceState {}

class AllStudentPerformanceErrorState extends AllStudentPerformanceState {
  final String message;
  const AllStudentPerformanceErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

