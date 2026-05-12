import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_home/data/models/student_home_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseStudentHomeRemoteDataSource {
  Future<StudentHomeModel> getStudentHome();
}


@LazySingleton(as: BaseStudentHomeRemoteDataSource)
class StudentHomeRemoteDataSource implements BaseStudentHomeRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   StudentHomeRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<StudentHomeModel> getStudentHome() async {
    try {
      return StudentHomeModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
