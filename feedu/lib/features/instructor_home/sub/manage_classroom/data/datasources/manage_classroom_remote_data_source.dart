import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/data/models/manage_classroom_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseManageClassroomRemoteDataSource {
  Future<ManageClassroomModel> getManageClassroom();
}


@LazySingleton(as: BaseManageClassroomRemoteDataSource)
class ManageClassroomRemoteDataSource implements BaseManageClassroomRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   ManageClassroomRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ManageClassroomModel> getManageClassroom() async {
    try {
      return ManageClassroomModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
