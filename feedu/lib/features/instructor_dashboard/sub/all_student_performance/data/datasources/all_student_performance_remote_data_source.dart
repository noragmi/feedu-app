import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/data/models/all_student_performance_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseAllStudentPerformanceRemoteDataSource {
  Future<AllStudentPerformanceModel> getAllStudentPerformance();
}


@LazySingleton(as: BaseAllStudentPerformanceRemoteDataSource)
class AllStudentPerformanceRemoteDataSource implements BaseAllStudentPerformanceRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   AllStudentPerformanceRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<AllStudentPerformanceModel> getAllStudentPerformance() async {
    try {

await _supabase.from('').insert('first_name');


      return AllStudentPerformanceModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
