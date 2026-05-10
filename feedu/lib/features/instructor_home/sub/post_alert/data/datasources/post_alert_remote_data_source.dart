import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/data/models/post_alert_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostAlertRemoteDataSource {
  Future<PostAlertModel> getPostAlert();
}


@LazySingleton(as: BasePostAlertRemoteDataSource)
class PostAlertRemoteDataSource implements BasePostAlertRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostAlertRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostAlertModel> getPostAlert() async {
    try {
      return PostAlertModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
