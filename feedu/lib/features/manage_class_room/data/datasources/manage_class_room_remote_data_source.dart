import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/manage_class_room/data/models/manage_class_room_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseManageClassRoomRemoteDataSource {
  Future<ManageClassRoomModel> getManageClassRoom();
}


@LazySingleton(as: BaseManageClassRoomRemoteDataSource)
class ManageClassRoomRemoteDataSource implements BaseManageClassRoomRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   ManageClassRoomRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ManageClassRoomModel> getManageClassRoom() async {
    try {
      return ManageClassRoomModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
