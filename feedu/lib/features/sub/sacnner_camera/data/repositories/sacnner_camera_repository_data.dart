
import 'package:feedu/core/services/mobile_scanner_service.dart';
import 'package:injectable/injectable.dart';
import 'package:mobile_scanner/src/mobile_scanner_controller.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/entities/sacnner_camera_entity.dart';

import 'package:feedu/features/sub/sacnner_camera/data/datasources/sacnner_camera_remote_data_source.dart';
import 'package:feedu/features/sub/sacnner_camera/data/models/sacnner_camera_model.dart';
import 'package:feedu/features/sub/sacnner_camera/domain/repositories/sacnner_camera_repository_domain.dart';

@LazySingleton(as: SacnnerCameraRepositoryDomain)
class SacnnerCameraRepositoryData implements SacnnerCameraRepositoryDomain{
  final BaseSacnnerCameraRemoteDataSource remoteDataSource;
 

  SacnnerCameraRepositoryData(this.remoteDataSource);

@override
  Future<Result<SacnnerCameraEntity, Failure>> getSacnnerCamera() async {
    try {
      final response = await remoteDataSource.getSacnnerCamera();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  MobileScannerController getController() {
   return remoteDataSource.getScannerController();
   
  }

  @override
  Future<void> startScanner() {
  return remoteDataSource.startScanner();
  }

  @override
  Future<void> stopScanner() {
  return remoteDataSource.stopScanner();
  }
  
  
  @override
  Future<Result<SacnnerCameraEntity, Failure>> getValueQRCode({required String qrCodeValueScanned}) async{
     try {
      final response = await remoteDataSource.getValueQRCode(qrCodeValueScanned: qrCodeValueScanned);
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
