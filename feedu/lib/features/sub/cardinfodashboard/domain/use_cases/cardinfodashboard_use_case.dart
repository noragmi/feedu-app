import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/entities/cardinfodashboard_entity.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/repositories/cardinfodashboard_repository_domain.dart';


@lazySingleton
class CardinfodashboardUseCase {
  final CardinfodashboardRepositoryDomain _repositoryData;

  CardinfodashboardUseCase(this._repositoryData);

   Future<Result<CardinfodashboardEntity, Failure>> getCardinfodashboard() async {
    return _repositoryData.getCardinfodashboard();
  }
}
