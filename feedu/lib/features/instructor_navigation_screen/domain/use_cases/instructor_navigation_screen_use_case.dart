import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_navigation_screen/domain/entities/instructor_navigation_screen_entity.dart';
import 'package:feedu/features/instructor_navigation_screen/domain/repositories/instructor_navigation_screen_repository_domain.dart';

@lazySingleton
class InstructorNavigationScreenUseCase {
  final NavigationScreenRepositoryDomain _repositoryData;

  InstructorNavigationScreenUseCase(this._repositoryData);

  Future<Result<NavigationScreenEntity, Failure>> getNavigationScreen() async {
    return _repositoryData.getNavigationScreen();
  }
}
