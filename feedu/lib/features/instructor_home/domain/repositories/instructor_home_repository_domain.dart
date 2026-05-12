import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/domain/entities/instructor_home_entity.dart';

abstract class InstructorHomeRepositoryDomain {
    Future<Result<InstructorHomeEntity, Failure>> getInstructorHome();
}
