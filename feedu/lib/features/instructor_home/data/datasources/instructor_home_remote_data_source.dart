import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_home/data/models/instructor_home_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorHomeRemoteDataSource {
  Future<InstructorHomeModel> getInstructorHome();
}


@LazySingleton(as: BaseInstructorHomeRemoteDataSource)
class InstructorHomeRemoteDataSource implements BaseInstructorHomeRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   InstructorHomeRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<InstructorHomeModel> getInstructorHome() async {
    try {
      return InstructorHomeModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
