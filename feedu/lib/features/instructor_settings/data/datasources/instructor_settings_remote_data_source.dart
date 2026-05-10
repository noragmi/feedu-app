import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_settings_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorSettingsRemoteDataSource {
  Future<InstructorSettingsModel> getInstructorSettings();
}


@LazySingleton(as: BaseInstructorSettingsRemoteDataSource)
class InstructorSettingsRemoteDataSource implements BaseInstructorSettingsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   InstructorSettingsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<InstructorSettingsModel> getInstructorSettings() async {
    try {
      return InstructorSettingsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
