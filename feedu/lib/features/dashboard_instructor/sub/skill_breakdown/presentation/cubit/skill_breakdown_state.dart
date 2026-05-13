import 'package:equatable/equatable.dart';

abstract class SkillBreakdownState extends Equatable {
  const SkillBreakdownState();

  @override
  List<Object?> get props => [];
}

class SkillBreakdownInitialState extends SkillBreakdownState {}
class SkillBreakdownSuccessState extends SkillBreakdownState {}

class SkillBreakdownErrorState extends SkillBreakdownState {
  final String message;
  const SkillBreakdownErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

