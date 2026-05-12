import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_navigation_screen/data/models/instructor_navigation_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseNavigationScreenRemoteDataSource {
  Future<NavigationScreenModel> getNavigationScreen();
}


@LazySingleton(as: BaseNavigationScreenRemoteDataSource)
class NavigationScreenRemoteDataSource implements BaseNavigationScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   NavigationScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<NavigationScreenModel> getNavigationScreen() async {
    try {
      return NavigationScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
