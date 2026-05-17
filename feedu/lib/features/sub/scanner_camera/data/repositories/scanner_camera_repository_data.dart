
import 'package:injectable/injectable.dart';
import 'package:mobile_scanner/src/mobile_scanner_controller.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/scanner_camera/domain/entities/scanner_camera_entity.dart';

import 'package:feedu/features/sub/scanner_camera/data/datasources/scanner_camera_remote_data_source.dart';
import 'package:feedu/features/sub/scanner_camera/data/models/scanner_camera_model.dart';
import 'package:feedu/features/sub/scanner_camera/domain/repositories/scanner_camera_repository_domain.dart';

@LazySingleton(as: ScannerCameraRepositoryDomain)
class ScannerCameraRepositoryData implements ScannerCameraRepositoryDomain{
  final BaseScannerCameraRemoteDataSource remoteDataSource;


  ScannerCameraRepositoryData(this.remoteDataSource);

@override
  Future<Result<ScannerCameraEntity, Failure>> getScannerCamera() async {
    try {
      final response = await remoteDataSource.getScannerCamera();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

 

  @override
  Future<Result<ScannerCameraEntity, Failure>> getValueQRCode({required String qrCodeValueScanned}) async{
     try {
      final response = await remoteDataSource.getValueQRCode(qrCodeValueScanned: qrCodeValueScanned);
      return Success(response.toEntity());
    }on Failure catch (whenError) {
      return Error(whenError);}catch (error) {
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
}
