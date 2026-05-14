import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/use_cases/skill_breakdown_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/cubit/skill_breakdown_state.dart';

class SkillBreakdownCubit extends Cubit<SkillBreakdownState> {
  final SkillBreakdownUseCase _skillBreakdownUseCase;

  SkillBreakdownCubit(this._skillBreakdownUseCase) : super(SkillBreakdownInitialState());
/*
  Future<void> getSkillBreakdownMethod() async {
    final result = await _skillBreakdownUseCase.getSkillBreakdown();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }*/
  Future<void> getSkillBreakdownMethod() async {
    emit(SkillBreakdownLoadingState());

    // await Future.delayed(
    //   const Duration(milliseconds: 500),
    // );

    final skills = [
      SkillBreakdownEntity(
        id: 1,
        title: "BLoC / State Mgmt",
        percentage: 92,
        weeklyChange: 3,
        isUp: true,
      ),
      SkillBreakdownEntity(
        id: 2,
        title: "Clean Architecture",
        percentage: 85,
        weeklyChange: 2,
        isUp: true,
      ),
      SkillBreakdownEntity(
        id: 3,
        title: "Dart OOP",
        percentage: 70,
        weeklyChange: 1,
        isUp: false,
      ),
    ];

    emit(
      SkillBreakdownSuccessState(
        skills: skills,
      ),
    );
  }


  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
