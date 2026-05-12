import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/forgetpassword/data/models/forgetpassword_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseForgetpasswordRemoteDataSource {
  Future<ForgetpasswordModel> getForgetpassword();
}


@LazySingleton(as: BaseForgetpasswordRemoteDataSource)
class ForgetpasswordRemoteDataSource implements BaseForgetpasswordRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   ForgetpasswordRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ForgetpasswordModel> getForgetpassword() async {
    try {
      return ForgetpasswordModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
