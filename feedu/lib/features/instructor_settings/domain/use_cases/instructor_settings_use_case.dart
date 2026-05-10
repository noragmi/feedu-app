import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_settings_entity.dart';
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository_domain.dart';


@lazySingleton
class InstructorSettingsUseCase {
  final InstructorSettingsRepositoryDomain _repositoryData;

  InstructorSettingsUseCase(this._repositoryData);

   Future<Result<InstructorSettingsEntity, Failure>> getInstructorSettings() async {
    return _repositoryData.getInstructorSettings();
  }
}
