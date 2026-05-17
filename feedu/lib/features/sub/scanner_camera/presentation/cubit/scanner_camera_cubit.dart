import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/scanner_camera/domain/use_cases/scanner_camera_use_case.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/cubit/scanner_camera_state.dart';

class ScannerCameraCubit extends Cubit<ScannerCameraState> {
  final ScannerCameraUseCase _scannerCameraUseCase;

  ScannerCameraCubit(this._scannerCameraUseCase) : super(ScannerCameraInitialState());

  Future<void> getScannerCameraMethod() async {
    final result = await _scannerCameraUseCase.getScannerCamera();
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
