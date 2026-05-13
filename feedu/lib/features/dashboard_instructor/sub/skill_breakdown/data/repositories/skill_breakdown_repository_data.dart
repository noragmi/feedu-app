
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';

import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/data/datasources/skill_breakdown_remote_data_source.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/data/models/skill_breakdown_model.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/repositories/skill_breakdown_repository_domain.dart';

@LazySingleton(as: SkillBreakdownRepositoryDomain)
class SkillBreakdownRepositoryData implements SkillBreakdownRepositoryDomain{
  final BaseSkillBreakdownRemoteDataSource remoteDataSource;


  SkillBreakdownRepositoryData(this.remoteDataSource);

@override
  Future<Result<SkillBreakdownEntity, Failure>> getSkillBreakdown() async {
    try {
      final response = await remoteDataSource.getSkillBreakdown();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
