import 'package:equatable/equatable.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';

abstract class SkillBreakdownState extends Equatable {
  const SkillBreakdownState();

  @override
  List<Object?> get props => [];
}

class SkillBreakdownInitialState extends SkillBreakdownState {}
 
class SkillBreakdownLoadingState extends SkillBreakdownState {}

//class SkillBreakdownSuccessState extends SkillBreakdownState {}
class SkillBreakdownSuccessState extends SkillBreakdownState {
  final List<SkillBreakdownEntity> skills;

  const SkillBreakdownSuccessState({
    required this.skills,
  });

  @override
  List<Object?> get props => [skills];
}

class SkillBreakdownErrorState extends SkillBreakdownState {
  final String message;
  const SkillBreakdownErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

