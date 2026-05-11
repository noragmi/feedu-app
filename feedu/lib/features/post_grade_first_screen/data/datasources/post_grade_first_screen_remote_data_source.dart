import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/post_grade_first_screen/data/models/post_grade_first_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostGradeFirstScreenRemoteDataSource {
  Future<PostGradeFirstScreenModel> getPostGradeFirstScreen();
}


@LazySingleton(as: BasePostGradeFirstScreenRemoteDataSource)
class PostGradeFirstScreenRemoteDataSource implements BasePostGradeFirstScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostGradeFirstScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostGradeFirstScreenModel> getPostGradeFirstScreen() async {
    try {
      return PostGradeFirstScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
