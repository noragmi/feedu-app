import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/data/models/post_grade_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BasePostGradeRemoteDataSource {
  Future<PostGradeModel> getPostGrade();
}


@LazySingleton(as: BasePostGradeRemoteDataSource)
class PostGradeRemoteDataSource implements BasePostGradeRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   PostGradeRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<PostGradeModel> getPostGrade() async {
    try {
      return PostGradeModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
