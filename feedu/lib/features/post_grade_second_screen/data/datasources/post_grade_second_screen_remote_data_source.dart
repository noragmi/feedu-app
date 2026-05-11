import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/post_grade_second_screen/data/models/post_grade_second_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostGradeSecondScreenRemoteDataSource {
  Future<PostGradeSecondScreenModel> getPostGradeSecondScreen();
}


@LazySingleton(as: BasePostGradeSecondScreenRemoteDataSource)
class PostGradeSecondScreenRemoteDataSource implements BasePostGradeSecondScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostGradeSecondScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostGradeSecondScreenModel> getPostGradeSecondScreen() async {
    try {
      return PostGradeSecondScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
