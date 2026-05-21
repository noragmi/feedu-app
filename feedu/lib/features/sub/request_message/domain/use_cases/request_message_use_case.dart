import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/request_message/domain/entities/request_message_entity.dart';
import 'package:feedu/features/sub/request_message/domain/repositories/request_message_repository_domain.dart';

@lazySingleton
class RequestMessageUseCase {
  final RequestMessageRepositoryDomain _repository;

  RequestMessageUseCase(this._repository);

  Future<Result<List<RequestMessageEntity>, Failure>> getRequestMessages({  required String bootcampId,}) {
    return _repository.getRequestMessages(bootcampId: bootcampId);
  }

  Future<Result<void, Failure>> addRequestMessage({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  }) {
    return _repository.addRequestMessage(
      studentId: studentId,
      bootcampId: bootcampId,
      bootcampName: bootcampName,
    );
  }

  Future<Result<void, Failure>> deleteRequestMessage({
   required String studentId, required String bootcampId
  }) {
    return _repository.deleteRequestMessage( studentId:studentId, bootcampId:bootcampId);
  }
}
