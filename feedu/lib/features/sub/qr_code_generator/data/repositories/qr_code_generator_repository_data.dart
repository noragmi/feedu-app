
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/entities/qr_code_generator_entity.dart';

import 'package:feedu/features/sub/qr_code_generator/data/datasources/qr_code_generator_remote_data_source.dart';
import 'package:feedu/features/sub/qr_code_generator/data/models/qr_code_generator_model.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/repositories/qr_code_generator_repository_domain.dart';

@LazySingleton(as: QrCodeGeneratorRepositoryDomain)
class QrCodeGeneratorRepositoryData implements QrCodeGeneratorRepositoryDomain{
  final BaseQrCodeGeneratorRemoteDataSource remoteDataSource;


  QrCodeGeneratorRepositoryData(this.remoteDataSource);

@override
  Future<Result<QrCodeGeneratorEntity, Failure>> getQrCodeGenerator() async {
    try {
      final response = await remoteDataSource.getQrCodeGenerator();
      return Success(response.toEntity());
   }on Failure catch (whenError) {
      return Error(whenError);}catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
