import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_settings_entity.dart';

abstract class InstructorSettingsRepositoryDomain {
    Future<Result<InstructorSettingsEntity, Failure>> getInstructorSettings();
}
