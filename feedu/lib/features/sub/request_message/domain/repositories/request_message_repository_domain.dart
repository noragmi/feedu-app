import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/request_message/domain/entities/request_message_entity.dart';

abstract class RequestMessageRepositoryDomain {
  Future<Result<List<RequestMessageEntity>, Failure>> getRequestMessages({  required String bootcampId,});

  Future<Result<void, Failure>> addRequestMessage({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  });

  Future<Result<void, Failure>> deleteRequestMessage({
   required String studentId, required String bootcampId
  });
}
