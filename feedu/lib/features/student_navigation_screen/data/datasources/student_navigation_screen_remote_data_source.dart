import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_navigation_screen/data/models/student_navigation_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseStudentNavigationScreenRemoteDataSource {
  Future<StudentNavigationScreenModel> getStudentNavigationScreen();
}


@LazySingleton(as: BaseStudentNavigationScreenRemoteDataSource)
class StudentNavigationScreenRemoteDataSource implements BaseStudentNavigationScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   StudentNavigationScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<StudentNavigationScreenModel> getStudentNavigationScreen() async {
    try {
      return StudentNavigationScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
