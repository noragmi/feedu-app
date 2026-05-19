import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/post_task_screen/data/models/post_task_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostTaskScreenRemoteDataSource {
  Future<PostTaskScreenModel> getPostTaskScreen();
}


@LazySingleton(as: BasePostTaskScreenRemoteDataSource)
class PostTaskScreenRemoteDataSource implements BasePostTaskScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostTaskScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostTaskScreenModel> getPostTaskScreen() async {
    try {
      return PostTaskScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
