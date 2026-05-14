import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/models/create_classroom_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseCreateClassroomRemoteDataSource {
  Future<CreateClassroomModel> getCreateClassroom();
}


@LazySingleton(as: BaseCreateClassroomRemoteDataSource)
class CreateClassroomRemoteDataSource implements BaseCreateClassroomRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   CreateClassroomRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<CreateClassroomModel> getCreateClassroom() async {
    try {
      return CreateClassroomModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
