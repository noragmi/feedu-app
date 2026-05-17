import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/task_details/sub/submit_task/data/models/submit_task_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseSubmitTaskRemoteDataSource {
  Future<SubmitTaskModel> getSubmitTask();
}


@LazySingleton(as: BaseSubmitTaskRemoteDataSource)
class SubmitTaskRemoteDataSource implements BaseSubmitTaskRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   SubmitTaskRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<SubmitTaskModel> getSubmitTask() async {
    try {
      return SubmitTaskModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
