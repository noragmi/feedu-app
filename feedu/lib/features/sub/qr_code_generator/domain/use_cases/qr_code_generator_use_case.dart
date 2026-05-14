import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/entities/qr_code_generator_entity.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/repositories/qr_code_generator_repository_domain.dart';


@lazySingleton
class QrCodeGeneratorUseCase {
  final QrCodeGeneratorRepositoryDomain _repositoryData;

  QrCodeGeneratorUseCase(this._repositoryData);

   Future<Result<QrCodeGeneratorEntity, Failure>> getQrCodeGenerator() async {
    return _repositoryData.getQrCodeGenerator();
  }
}
