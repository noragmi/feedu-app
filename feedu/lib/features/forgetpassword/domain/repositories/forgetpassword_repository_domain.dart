import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/forgetpassword/domain/entities/forgetpassword_entity.dart';

abstract class ForgetpasswordRepositoryDomain {
    Future<Result<ForgetpasswordEntity, Failure>> getForgetpassword();
}
