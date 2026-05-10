import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/navigation_screen/domain/entities/navigation_screen_entity.dart';
import 'package:feedu/features/navigation_screen/domain/repositories/navigation_screen_repository_domain.dart';


@lazySingleton
class NavigationScreenUseCase {
  final NavigationScreenRepositoryDomain _repositoryData;

  NavigationScreenUseCase(this._repositoryData);

   Future<Result<NavigationScreenEntity, Failure>> getNavigationScreen() async {
    return _repositoryData.getNavigationScreen();
  }
}
