import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/domain/entities/student_settings_entity.dart';

abstract class StudentSettingsRepositoryDomain {
    Future<Result<StudentSettingsEntity, Failure>> getStudentSettings();
}
