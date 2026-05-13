
import 'package:feedu/core/common/entities/active_user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sign_in/domain/entities/sign_in_entity.dart';

import 'package:feedu/features/sign_in/data/datasources/sign_in_remote_data_source.dart';
import 'package:feedu/features/sign_in/data/models/sign_in_model.dart';
import 'package:feedu/features/sign_in/domain/repositories/sign_in_repository_domain.dart';

@LazySingleton(as: SignInRepositoryDomain)
class SignInRepositoryData implements SignInRepositoryDomain{
  final BaseSignInRemoteDataSource remoteDataSource;


  SignInRepositoryData(this.remoteDataSource);

  @override
  Future<Result<ActiveUserEntity, Failure>> signIn({required String email, required String password}) {
    // TODO: implement signIn
    throw UnimplementedError();
  }
}
