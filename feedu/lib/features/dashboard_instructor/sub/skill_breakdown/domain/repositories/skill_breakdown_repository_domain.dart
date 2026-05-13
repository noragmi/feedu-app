import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';

abstract class SkillBreakdownRepositoryDomain {
    Future<Result<SkillBreakdownEntity, Failure>> getSkillBreakdown();
}
