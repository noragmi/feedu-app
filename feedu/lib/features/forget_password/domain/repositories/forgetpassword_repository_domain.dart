import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/forget_password/domain/entities/forgetpassword_entity.dart';

abstract class ForgetPasswordRepositoryDomain {
    Future<Result<ForgetPasswordEntity, Failure>> getForgetPassword();
}
