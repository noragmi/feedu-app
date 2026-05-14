import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_settings/data/models/student_settings_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseStudentSettingsRemoteDataSource {
  Future<StudentSettingsModel> getStudentSettings();
}


@LazySingleton(as: BaseStudentSettingsRemoteDataSource)
class StudentSettingsRemoteDataSource implements BaseStudentSettingsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   StudentSettingsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<StudentSettingsModel> getStudentSettings() async {
    try {
      return StudentSettingsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
