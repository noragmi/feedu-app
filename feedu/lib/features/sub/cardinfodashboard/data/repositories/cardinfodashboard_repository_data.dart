
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/entities/cardinfodashboard_entity.dart';

import 'package:feedu/features/sub/cardinfodashboard/data/datasources/cardinfodashboard_remote_data_source.dart';
import 'package:feedu/features/sub/cardinfodashboard/data/models/cardinfodashboard_model.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/repositories/cardinfodashboard_repository_domain.dart';

@LazySingleton(as: CardinfodashboardRepositoryDomain)
class CardinfodashboardRepositoryData implements CardinfodashboardRepositoryDomain{
  final BaseCardinfodashboardRemoteDataSource remoteDataSource;


  CardinfodashboardRepositoryData(this.remoteDataSource);

@override
  Future<Result<CardinfodashboardEntity, Failure>> getCardinfodashboard() async {
    try {
      final response = await remoteDataSource.getCardinfodashboard();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
