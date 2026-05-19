import 'package:feedu/core/common/entities/user_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sign_up/domain/repositories/sign_up_repository_domain.dart';

@lazySingleton
class SignUpUseCase {
  final SignUpRepositoryDomain _repositoryData;

  SignUpUseCase(this._repositoryData);

  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String nationalId,
  }) async {
    return _repositoryData.signUp(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      nationalId: nationalId,
    );
  }
}
