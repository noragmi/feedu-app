import 'package:feedu/core/common/entities/user_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class SignInRepositoryDomain {
    Future<Result<UserEntity, Failure>> signIn({
    required String email,
    required String password,
  });


  
}
