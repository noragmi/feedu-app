import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/scanner_camera/domain/entities/scanner_camera_entity.dart';

abstract class ScannerCameraRepositoryDomain {
  Future<Result<ScannerCameraEntity, Failure>> getScannerCamera();
  MobileScannerController getController();
  Future<void> startScanner();
  Future<void> stopScanner();

  // here for passing the value
  Future <Result<ScannerCameraEntity, Failure>> getValueQRCode({required String qrCodeValueScanned});

}
