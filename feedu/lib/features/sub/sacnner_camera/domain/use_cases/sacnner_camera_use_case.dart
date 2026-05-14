import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/entities/sacnner_camera_entity.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/repositories/sacnner_camera_repository_domain.dart';


@lazySingleton
class SacnnerCameraUseCase {
  final SacnnerCameraRepositoryDomain _repositoryData;

  SacnnerCameraUseCase(this._repositoryData);

   Future<Result<SacnnerCameraEntity, Failure>> getSacnnerCamera() async {
    return _repositoryData.getSacnnerCamera();
  }
  MobileScannerController getController() {
    return _repositoryData.getController();
  }
  Future <void > startScanner() async{
    return _repositoryData.startScanner();
  }
  Future <void>stopScanner()async{
    return _repositoryData.stopScanner();
  }

  Future<Result<SacnnerCameraEntity, Failure>> getValueQRCode({required String qrCodeValueScanned}) async {
    return _repositoryData.getValueQRCode(qrCodeValueScanned: qrCodeValueScanned);
  }
}
