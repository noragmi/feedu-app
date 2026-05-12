import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_navigation_screen/domain/entities/instructor_navigation_screen_entity.dart';

abstract class NavigationScreenRepositoryDomain {
    Future<Result<NavigationScreenEntity, Failure>> getNavigationScreen();
}
