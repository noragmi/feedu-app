import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/data/models/grade_student_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseGradeStudentRemoteDataSource {
  Future<GradeStudentModel> getGradeStudent();
}


@LazySingleton(as: BaseGradeStudentRemoteDataSource)
class GradeStudentRemoteDataSource implements BaseGradeStudentRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   GradeStudentRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<GradeStudentModel> getGradeStudent() async {
    try {
      return GradeStudentModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
  /*@override
Future<GradeStudentModel> getGradeStudent() async {
  try {
    return GradeStudentModel(
      id: 1,
      status: "Accepted",
      grade: 95,
      projectName: "Flutter BloC",
      type: "Lab",
    );
  } catch (error) {
    throw FailureExceptions.getException(error);
  }
} */
}
