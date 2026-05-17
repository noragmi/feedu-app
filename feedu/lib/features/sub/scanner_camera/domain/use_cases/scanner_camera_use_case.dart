import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/scanner_camera/domain/entities/scanner_camera_entity.dart';
import 'package:feedu/features/sub/scanner_camera/domain/repositories/scanner_camera_repository_domain.dart';


@lazySingleton
class ScannerCameraUseCase {
  final ScannerCameraRepositoryDomain _repositoryData;

  ScannerCameraUseCase(this._repositoryData);

   Future<Result<ScannerCameraEntity, Failure>> getScannerCamera() async {
    return _repositoryData.getScannerCamera();
  }
}
