import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/use_cases/post_alert_use_case.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/presentation/cubit/post_alert_state.dart';

class PostAlertCubit extends Cubit<PostAlertState> {
  final PostAlertUseCase _postAlertUseCase;

  PostAlertCubit(this._postAlertUseCase) : super(PostAlertInitialState());

  Future<void> getPostAlertMethod() async {
    final result = await _postAlertUseCase.getPostAlert();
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
