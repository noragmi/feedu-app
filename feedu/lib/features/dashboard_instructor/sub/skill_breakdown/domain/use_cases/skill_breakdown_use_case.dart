import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/repositories/skill_breakdown_repository_domain.dart';


@lazySingleton
class SkillBreakdownUseCase {
  final SkillBreakdownRepositoryDomain _repositoryData;

  SkillBreakdownUseCase(this._repositoryData);

   Future<Result<SkillBreakdownEntity, Failure>> getSkillBreakdown() async {
    return _repositoryData.getSkillBreakdown();
  }
}
