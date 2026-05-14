import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/domain/entities/student_settings_entity.dart';
import 'package:feedu/features/student_settings/domain/repositories/student_settings_repository_domain.dart';


@lazySingleton
class StudentSettingsUseCase {
  final StudentSettingsRepositoryDomain _repositoryData;

  StudentSettingsUseCase(this._repositoryData);

   Future<Result<StudentSettingsEntity, Failure>> getStudentSettings() async {
    return _repositoryData.getStudentSettings();
  }
}
