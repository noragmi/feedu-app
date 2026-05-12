import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/dashboard_instructor/data/models/dashboard_instructor_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseDashboardInstructorRemoteDataSource {
  Future<DashboardInstructorModel> getDashboardInstructor();
}


@LazySingleton(as: BaseDashboardInstructorRemoteDataSource)
class DashboardInstructorRemoteDataSource implements BaseDashboardInstructorRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   DashboardInstructorRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<DashboardInstructorModel> getDashboardInstructor() async {
    try {
      return DashboardInstructorModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
