import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/data/models/skill_breakdown_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseSkillBreakdownRemoteDataSource {
  Future<SkillBreakdownModel> getSkillBreakdown();
}


@LazySingleton(as: BaseSkillBreakdownRemoteDataSource)
class SkillBreakdownRemoteDataSource implements BaseSkillBreakdownRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   SkillBreakdownRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<SkillBreakdownModel> getSkillBreakdown() async {
    try {
      return SkillBreakdownModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
