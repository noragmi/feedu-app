import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/entities/sacnner_camera_entity.dart';

abstract class SacnnerCameraRepositoryDomain {
  Future<Result<SacnnerCameraEntity, Failure>> getSacnnerCamera();
  MobileScannerController getController();
  Future<void> startScanner();
  Future<void> stopScanner();

  // here for passing the value
  Future <Result<SacnnerCameraEntity, Failure>> getValueQRCode({required String qrCodeValueScanned});

}
