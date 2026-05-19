import 'package:feedu/core/common/entities/user_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class SignUpRepositoryDomain {
  Future<Result<UserEntity, Failure>> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String nationalId,
  });
}
