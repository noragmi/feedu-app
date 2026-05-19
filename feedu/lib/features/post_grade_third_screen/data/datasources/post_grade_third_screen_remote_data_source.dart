import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/post_grade_third_screen/data/models/post_grade_third_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostGradeThirdScreenRemoteDataSource {
  Future<PostGradeThirdScreenModel> getPostGradeThirdScreen();
}


@LazySingleton(as: BasePostGradeThirdScreenRemoteDataSource)
class PostGradeThirdScreenRemoteDataSource implements BasePostGradeThirdScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostGradeThirdScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostGradeThirdScreenModel> getPostGradeThirdScreen() async {
    try {
      return PostGradeThirdScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
