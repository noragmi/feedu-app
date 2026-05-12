import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/data/models/performance_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePerformanceRemoteDataSource {
  Future<PerformanceModel> getPerformance();
}


@LazySingleton(as: BasePerformanceRemoteDataSource)
class PerformanceRemoteDataSource implements BasePerformanceRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PerformanceRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PerformanceModel> getPerformance() async {
    try {
      return PerformanceModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
