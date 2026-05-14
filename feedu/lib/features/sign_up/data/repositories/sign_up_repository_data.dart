import 'package:feedu/core/common/entities/user_entity.dart';
import 'package:feedu/core/common/models/user_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';

import 'package:feedu/features/sign_up/data/datasources/sign_up_remote_data_source.dart';
import 'package:feedu/features/sign_up/domain/repositories/sign_up_repository_domain.dart';

@LazySingleton(as: SignUpRepositoryDomain)
class SignUpRepositoryData implements SignUpRepositoryDomain {
  final BaseSignUpRemoteDataSource remoteDataSource;

  SignUpRepositoryData(this.remoteDataSource);

  @override
  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String nationalId,
  }) async {
    try {
      final response = await remoteDataSource.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        nationalId: nationalId,
      );
      return Success(response.toEntity());
    } on Failure catch (error) {
      return Error(error);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
