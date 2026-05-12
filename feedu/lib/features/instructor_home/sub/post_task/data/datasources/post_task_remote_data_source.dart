import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_home/sub/post_task/data/models/post_task_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostTaskRemoteDataSource {
  Future<PostTaskModel> getPostTask();
}


@LazySingleton(as: BasePostTaskRemoteDataSource)
class PostTaskRemoteDataSource implements BasePostTaskRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostTaskRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostTaskModel> getPostTask() async {
    try {
      return PostTaskModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
