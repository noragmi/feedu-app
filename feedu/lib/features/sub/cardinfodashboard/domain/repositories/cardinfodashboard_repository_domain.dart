import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/sub/cardinfodashboard/domain/entities/cardinfodashboard_entity.dart';

abstract class CardinfodashboardRepositoryDomain {
    Future<Result<CardinfodashboardEntity, Failure>> getCardinfodashboard();
}
