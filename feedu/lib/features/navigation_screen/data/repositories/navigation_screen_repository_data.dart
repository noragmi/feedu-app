
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/navigation_screen/domain/entities/navigation_screen_entity.dart';

import 'package:feedu/features/navigation_screen/data/datasources/navigation_screen_remote_data_source.dart';
import 'package:feedu/features/navigation_screen/data/models/navigation_screen_model.dart';
import 'package:feedu/features/navigation_screen/domain/repositories/navigation_screen_repository_domain.dart';

@LazySingleton(as: NavigationScreenRepositoryDomain)
class NavigationScreenRepositoryData implements NavigationScreenRepositoryDomain{
  final BaseNavigationScreenRemoteDataSource remoteDataSource;


  NavigationScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<NavigationScreenEntity, Failure>> getNavigationScreen() async {
    try {
      final response = await remoteDataSource.getNavigationScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
