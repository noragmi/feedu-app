import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/role_selection/data/models/role_selection_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseRoleSelectionRemoteDataSource {
  Future<RoleSelectionModel> getRoleSelection();
}


@LazySingleton(as: BaseRoleSelectionRemoteDataSource)
class RoleSelectionRemoteDataSource implements BaseRoleSelectionRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   RoleSelectionRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<RoleSelectionModel> getRoleSelection() async {
    try {
      return RoleSelectionModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
