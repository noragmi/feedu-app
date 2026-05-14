import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/entities/qr_code_generator_entity.dart';

abstract class QrCodeGeneratorRepositoryDomain {
    Future<Result<QrCodeGeneratorEntity, Failure>> getQrCodeGenerator();
}
