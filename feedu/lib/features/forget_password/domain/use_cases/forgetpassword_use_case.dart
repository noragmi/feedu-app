import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/forget_password/domain/entities/forgetpassword_entity.dart';
import 'package:feedu/features/forget_password/domain/repositories/forgetpassword_repository_domain.dart';


@lazySingleton
class ForgetPasswordUseCase {
  final ForgetPasswordRepositoryDomain _repositoryData;

  ForgetPasswordUseCase(this._repositoryData);

   Future<Result<ForgetPasswordEntity, Failure>> getForgetPassword() async {
    return _repositoryData.getForgetPassword();
  }
}
