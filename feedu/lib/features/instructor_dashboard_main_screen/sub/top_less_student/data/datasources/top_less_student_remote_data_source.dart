import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/models/top_less_student_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseTopLessStudentRemoteDataSource {
  Future<List<TopLessStudentModel>> getTopStudent({
    required String bootcampId,
  });

  Future<List<TopLessStudentModel>> getLessStudent({
    required String bootcampId,
  });
}

@LazySingleton(as: BaseTopLessStudentRemoteDataSource)
class TopLessStudentRemoteDataSource
    implements BaseTopLessStudentRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  TopLessStudentRemoteDataSource(
    this._localKeysService,
    this._supabase,
  );

  @override
  Future<List<TopLessStudentModel>> getTopStudent({
    required String bootcampId,
  }) async {
    try {
      // TODO: later replace this static list with Supabase select
      final response = [
        {
          'id': 1,
          'firstName': 'Sara',
          'lastName': 'Al-Omari',
          'grade': 94,
          'status': 'Passed',
        },
        {
          'id': 2,
          'firstName': 'Mohammad',
          'lastName': 'Al-Ghamdi',
          'grade': 91,
          'status': 'Passed',
        },
        {
          'id': 3,
          'firstName': 'Reem',
          'lastName': 'Al-Shahri',
          'grade': 89,
          'status': 'Passed',
        },
        {
          'id': 4,
          'firstName': 'Nora',
          'lastName': 'Al-Ghamdi',
          'grade': 87,
          'status': 'In Progress',
        },
        {
          'id': 5,
          'firstName': 'Wael',
          'lastName': 'Al-Zahrani',
          'grade': 84,
          'status': 'In Progress',
        },
      ];

      response.sort(
        (a, b) => (b['grade'] as int).compareTo(a['grade'] as int),
      );

      return response
          .map((json) => TopLessStudentModel.fromJson(json))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<List<TopLessStudentModel>> getLessStudent({
    required String bootcampId,
  }) async {
    try {
      // TODO: later replace this static list with Supabase select
      final response = [
        {
          'id': 1,
          'firstName': 'Sara',
          'lastName': 'Al-Omari',
          'grade': 94,
          'status': 'Passed',
        },
        {
          'id': 2,
          'firstName': 'Mohammad',
          'lastName': 'Al-Ghamdi',
          'grade': 91,
          'status': 'Passed',
        },
        {
          'id': 3,
          'firstName': 'Reem',
          'lastName': 'Al-Shahri',
          'grade': 89,
          'status': 'Passed',
        },
        {
          'id': 4,
          'firstName': 'Nora',
          'lastName': 'Al-Ghamdi',
          'grade': 87,
          'status': 'In Progress',
        },
        {
          'id': 5,
          'firstName': 'Wael',
          'lastName': 'Al-Zahrani',
          'grade': 84,
          'status': 'In Progress',
        },
      ];
// final responseData =await _supabase.
      response.sort(
        (a, b) => (a['grade'] as int).compareTo(b['grade'] as int),
      );

      return response
          .map((json) => TopLessStudentModel.fromJson(json))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
/*
abstract class BaseTopLessStudentRemoteDataSource {
  Future<TopLessStudentModel> getTopLessStudent();
   Future<List<TopLessStudentModel>> getTopStudent({
    required String bootcampId,
    required bool isTop,
  });
     Future<List<TopLessStudentModel>>getLessStudent({
    required String bootcampId,
    required bool isTop,
  });
  
}


@LazySingleton(as: BaseTopLessStudentRemoteDataSource)
class TopLessStudentRemoteDataSource implements BaseTopLessStudentRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   TopLessStudentRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<TopLessStudentModel> getTopLessStudent() async {
    try {
      return TopLessStudentModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
  // he make the is top so he can see the 
  @override
  Future<List<TopLessStudentModel>> getLessStudent({required String bootcampId, required bool isTop}) {
    // TODO: implement getLessStudent
    throw UnimplementedError();
  }
  
  @override
  Future<List<TopLessStudentModel>> getTopStudent({required String bootcampId, required bool isTop}) {
    // TODO: implement getTopStudent
    throw UnimplementedError();
  }
  
 
}
*/