import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/use_cases/sacnner_camera_use_case.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/cubit/sacnner_camera_state.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class SacnnerCameraCubit extends Cubit<SacnnerCameraState> {
  final SacnnerCameraUseCase _sacnnerCameraUseCase;

  bool _isScanned = false;

  SacnnerCameraCubit(this._sacnnerCameraUseCase)
      : super(SacnnerCameraInitialState());

  MobileScannerController get controller {
    return _sacnnerCameraUseCase.getController();
  }

  Future<void> startScanner() async {
    _isScanned = false;

    emit(SacnnerCameraScanningState());

    // عشان الودجت تلحق تظهر قبل تشغيل الكاميرا
    await Future.delayed(const Duration(milliseconds: 300));

    await _sacnnerCameraUseCase.startScanner();
  }

  Future<void> stopScanner() async {
    _isScanned = false;

    await _sacnnerCameraUseCase.stopScanner();

    emit(SacnnerCameraInitialState());
  }

  Future<void> onDetect(BarcodeCapture capture) async {
    if (_isScanned) return;

    final value = capture.barcodes.first.rawValue;

    if (value == null || value.isEmpty) {
      emit(
        const SacnnerCameraErrorState(
          message: 'QR code is empty',
        ),
      );
      return;
    }

    _isScanned = true;

    await _sacnnerCameraUseCase.stopScanner();

    emit(
      SacnnerCameraConfirmState(
        value: value,
      ),
    );
  }

  Future<void> joinBootcamp({
    required String qrCodeValue,
  }) async {
    emit(SacnnerCameraScanningState());

    final result = await _sacnnerCameraUseCase.getValueQRCode(
      qrCodeValueScanned: qrCodeValue,
    );

    result.when(
      (success) {
        emit(
          const SacnnerCameraSuccessState(
            value: 'Request sent successfully',
          ),
        );
      },
      (error) {
        emit(
          SacnnerCameraErrorState(
            message: error.message,
          ),
        );
      },
    );
  }

  Future<void> resetScanner() async {
    _isScanned = false;

    await _sacnnerCameraUseCase.stopScanner();

    emit(SacnnerCameraInitialState());
  }

  @override
  Future<void> close() async {
    await _sacnnerCameraUseCase.stopScanner();
    return super.close();
  }
}
