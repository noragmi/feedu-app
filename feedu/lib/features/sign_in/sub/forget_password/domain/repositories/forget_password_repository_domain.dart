import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sign_in/sub/forget_password/domain/entities/forget_password_entity.dart';

abstract class ForgetPasswordRepositoryDomain {
    Future<Result<ForgetPasswordEntity, Failure>> getForgetPassword();
}
