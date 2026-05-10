import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_dashboard/data/models/instructor_dashboard_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorDashboardRemoteDataSource {
  Future<InstructorDashboardModel> getInstructorDashboard();
}


@LazySingleton(as: BaseInstructorDashboardRemoteDataSource)
class InstructorDashboardRemoteDataSource implements BaseInstructorDashboardRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   InstructorDashboardRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<InstructorDashboardModel> getInstructorDashboard() async {
    try {
      return InstructorDashboardModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
