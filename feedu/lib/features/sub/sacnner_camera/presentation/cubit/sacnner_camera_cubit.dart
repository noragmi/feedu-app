import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/use_cases/sacnner_camera_use_case.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_state.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class SacnnerCameraCubit extends Cubit<SacnnerCameraState> {
  final SacnnerCameraUseCase _sacnnerCameraUseCase;
  
  bool _isScanned = false;

  SacnnerCameraCubit(this._sacnnerCameraUseCase) : super(SacnnerCameraInitialState());

  Future<void> getSacnnerCameraMethod() async {
    final result = await _sacnnerCameraUseCase.getSacnnerCamera();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );

  }

    MobileScannerController get controller {
    return _sacnnerCameraUseCase.getController();
  }





  Future<void> startScanner() async {
  _isScanned = false;
  emit(SacnnerCameraScanningState());

  await _sacnnerCameraUseCase.startScanner();
}



Future<void> stopScanner() async {
  await _sacnnerCameraUseCase.stopScanner();
  emit(SacnnerCameraInitialState());
}





 Future<void> onDetect(BarcodeCapture capture) async {
  if (_isScanned) return;
  final value = capture.barcodes.first.rawValue;
  if (value == null || value.isEmpty) {
    emit(const SacnnerCameraErrorState(message: 'QR code is empty'));
    return;
  }
 
  _isScanned = true;
  
// here pass the qr code value to the supabase 
  await _sacnnerCameraUseCase.getValueQRCode(qrCodeValueScanned: value);

  await Future.delayed(const Duration(seconds: 3));
  await _sacnnerCameraUseCase.stopScanner();
  emit(SacnnerCameraSuccessState(value: value));
}




  Future<void> resetScanner() async {
  _isScanned = false;
  emit(SacnnerCameraInitialState());
  await _sacnnerCameraUseCase.startScanner();
}


// here pass the qr code value to the supabase 

 
  @override
  Future<void> close() async{
      await _sacnnerCameraUseCase.stopScanner();
    //here is when close cubit
    return super.close();
  }
}
