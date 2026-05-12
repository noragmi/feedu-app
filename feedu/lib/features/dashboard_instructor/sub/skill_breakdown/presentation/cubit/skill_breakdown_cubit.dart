import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/use_cases/skill_breakdown_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/cubit/skill_breakdown_state.dart';

class SkillBreakdownCubit extends Cubit<SkillBreakdownState> {
  final SkillBreakdownUseCase _skillBreakdownUseCase;

  SkillBreakdownCubit(this._skillBreakdownUseCase) : super(SkillBreakdownInitialState());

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
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
