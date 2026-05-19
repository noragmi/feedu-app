import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/use_cases/cardinfodashboard_use_case.dart';
import 'package:feedu/features/sub/cardinfodashboard/presentation/cubit/cardinfodashboard_state.dart';

class CardinfodashboardCubit extends Cubit<CardinfodashboardState> {
  final CardinfodashboardUseCase _cardinfodashboardUseCase;

  CardinfodashboardCubit(this._cardinfodashboardUseCase) : super(CardinfodashboardInitialState());

  Future<void> getCardinfodashboardMethod() async {
    final result = await _cardinfodashboardUseCase.getCardinfodashboard();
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
