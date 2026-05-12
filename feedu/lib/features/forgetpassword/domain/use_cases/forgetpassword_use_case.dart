import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/forgetpassword/domain/entities/forgetpassword_entity.dart';
import 'package:feedu/features/forgetpassword/domain/repositories/forgetpassword_repository_domain.dart';


@lazySingleton
class ForgetpasswordUseCase {
  final ForgetpasswordRepositoryDomain _repositoryData;

  ForgetpasswordUseCase(this._repositoryData);

   Future<Result<ForgetpasswordEntity, Failure>> getForgetpassword() async {
    return _repositoryData.getForgetpassword();
  }
}
