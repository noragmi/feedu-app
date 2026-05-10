import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/navigation_screen/domain/entities/navigation_screen_entity.dart';

abstract class NavigationScreenRepositoryDomain {
    Future<Result<NavigationScreenEntity, Failure>> getNavigationScreen();
}
