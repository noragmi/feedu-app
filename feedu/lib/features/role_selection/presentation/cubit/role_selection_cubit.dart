import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/role_selection/domain/use_cases/role_selection_use_case.dart';
import 'package:feedu/features/role_selection/presentation/cubit/role_selection_state.dart';

class RoleSelectionCubit extends Cubit<RoleSelectionState> {
  final RoleSelectionUseCase _roleSelectionUseCase;

  RoleSelectionCubit(this._roleSelectionUseCase) : super(RoleSelectionInitialState());

  Future<void> getRoleSelectionMethod() async {
    final result = await _roleSelectionUseCase.getRoleSelection();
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
