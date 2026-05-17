import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/all_tasks/data/models/all_tasks_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseAllTasksRemoteDataSource {
  Future<AllTasksModel> getAllTasks();
}


@LazySingleton(as: BaseAllTasksRemoteDataSource)
class AllTasksRemoteDataSource implements BaseAllTasksRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   AllTasksRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<AllTasksModel> getAllTasks() async {
    try {
      return AllTasksModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
