import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/task_details/data/models/task_details_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseTaskDetailsRemoteDataSource {
  Future<TaskDetailsModel> getTaskDetails();
}


@LazySingleton(as: BaseTaskDetailsRemoteDataSource)
class TaskDetailsRemoteDataSource implements BaseTaskDetailsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   TaskDetailsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<TaskDetailsModel> getTaskDetails() async {
    try {
      return TaskDetailsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
