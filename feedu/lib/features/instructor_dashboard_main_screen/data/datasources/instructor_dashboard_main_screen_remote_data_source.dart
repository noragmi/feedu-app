import 'package:feedu/core/common/models/student_dashboard_model/student_dashboard_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorDashboardMainScreenRemoteDataSource {
Future<List<StudentDashboardInstructorModel>>  getInstructorDashboardMainScreen();
}


@LazySingleton(as: BaseInstructorDashboardMainScreenRemoteDataSource)
class InstructorDashboardMainScreenRemoteDataSource implements BaseInstructorDashboardMainScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
 
  
  

   InstructorDashboardMainScreenRemoteDataSource( this._supabase);



    @override
  Future<List<StudentDashboardInstructorModel>> getInstructorDashboardMainScreen() async {
    try {
       final response = await _supabase
        .from('student_dashboard_view')
        .select()
        .order('first_name', ascending: true);

    return response
        .map<StudentDashboardInstructorModel>(
          (json) => StudentDashboardInstructorModel.fromJson(json),
        )
        .toList();

    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
