import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/scanner_camera/domain/use_cases/scanner_camera_use_case.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/cubit/scanner_camera_state.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerCameraCubit extends Cubit<ScannerCameraState> {
  final ScannerCameraUseCase _scannerCameraUseCase;
 bool _isScanned = false ;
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
 MobileScannerController get controller {
    return _scannerCameraUseCase.getController();
  }
  Future<void> startScanner() async {
    _isScanned = false;

    emit(ScannerCameraScanningState());

   
    await Future.delayed(const Duration(milliseconds: 600));

    await _scannerCameraUseCase.startScanner();
  }

 Future<void> stopScanner() async {
    _isScanned = false;

    await _scannerCameraUseCase.stopScanner();

    emit(ScannerCameraInitialState());
  }


  Future<void> onDetect(BarcodeCapture capture) async {
    if (_isScanned) return;

    final value = capture.barcodes.first.rawValue;

    if (value == null || value.isEmpty) {
      emit(
        const ScannerCameraErrorState(
          message: 'QR code is empty',
        ),
      );
      return;
    }

    _isScanned = true;

    await _scannerCameraUseCase.stopScanner();

    emit(
      ScannerCameraConfirmState(
        value: value,
      ),
    );
  }

  Future<void> joinBootcamp({
    required String qrCodeValue,
  }) async {
    emit(ScannerCameraScanningState());

    final result = await _scannerCameraUseCase.getValueQRCode(
      qrCodeValueScanned: qrCodeValue,
    );

    result.when(
      (success) {
        emit(
          const ScannerCameraSuccessState(
            value: 'Request sent successfully',
          ),
        );
      },
      (error) {
        emit(
          ScannerCameraErrorState(
            message: error.message,
          ),
        );
      },
    );
  }

  Future<void> resetScanner() async {
    _isScanned = false;

    await _scannerCameraUseCase.stopScanner();

    emit(ScannerCameraInitialState());
  }

  @override
  Future<void> close() async {
    await _scannerCameraUseCase.stopScanner();
    return super.close();
  }
}
