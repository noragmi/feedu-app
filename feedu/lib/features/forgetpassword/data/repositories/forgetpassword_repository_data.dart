
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/forgetpassword/domain/entities/forgetpassword_entity.dart';

import 'package:feedu/features/forgetpassword/data/datasources/forgetpassword_remote_data_source.dart';
import 'package:feedu/features/forgetpassword/data/models/forgetpassword_model.dart';
import 'package:feedu/features/forgetpassword/domain/repositories/forgetpassword_repository_domain.dart';

@LazySingleton(as: ForgetpasswordRepositoryDomain)
class ForgetpasswordRepositoryData implements ForgetpasswordRepositoryDomain{
  final BaseForgetpasswordRemoteDataSource remoteDataSource;


  ForgetpasswordRepositoryData(this.remoteDataSource);

@override
  Future<Result<ForgetpasswordEntity, Failure>> getForgetpassword() async {
    try {
      final response = await remoteDataSource.getForgetpassword();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
