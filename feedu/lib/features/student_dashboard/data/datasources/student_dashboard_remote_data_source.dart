import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_dashboard/data/models/student_dashboard_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseStudentDashboardRemoteDataSource {
  Future<StudentDashboardModel> getStudentDashboard();
}


@LazySingleton(as: BaseStudentDashboardRemoteDataSource)
class StudentDashboardRemoteDataSource implements BaseStudentDashboardRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   StudentDashboardRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<StudentDashboardModel> getStudentDashboard() async {
    try {
      return StudentDashboardModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
