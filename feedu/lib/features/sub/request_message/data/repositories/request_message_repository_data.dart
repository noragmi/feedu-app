
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/request_message/domain/entities/request_message_entity.dart';
import 'package:feedu/features/sub/request_message/data/datasources/request_message_remote_data_source.dart';
import 'package:feedu/features/sub/request_message/data/models/request_message_model.dart';
import 'package:feedu/features/sub/request_message/domain/repositories/request_message_repository_domain.dart';

@LazySingleton(as: RequestMessageRepositoryDomain)
class RequestMessageRepositoryData implements RequestMessageRepositoryDomain {
  final BaseRequestMessageRemoteDataSource remoteDataSource;

  RequestMessageRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<RequestMessageEntity>, Failure>> getRequestMessages({  required String bootcampId,}) async {
    try {
      final response = await remoteDataSource.getRequestMessages(bootcampId: bootcampId );

      final requests = response.map((model) => model.toEntity()).toList();

      return Success(requests);
  }on Failure catch (whenError) {
      return Error(whenError);}catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<void, Failure>> addRequestMessage({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  }) async {
    try {
      await remoteDataSource.addRequestMessage(
        studentId: studentId,
        bootcampId: bootcampId,
        bootcampName: bootcampName,
      );

      return const Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<void, Failure>> deleteRequestMessage({
 required String studentId, required String bootcampId
  }) async {
    try {
      await remoteDataSource.deleteRequestMessage( studentId:studentId, bootcampId:bootcampId);

      return const Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
