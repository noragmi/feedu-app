import 'dart:convert';

import 'package:feedu/core/common/models/active_student_model.dart';
import 'package:feedu/core/extensions/date_extensions.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BasePostGradeFirstScreenRemoteDataSource {
  Future<List<ActiveStudentModel>> getEnrolledStudents();
}

@LazySingleton(as: BasePostGradeFirstScreenRemoteDataSource)
class PostGradeFirstScreenRemoteDataSource
    implements BasePostGradeFirstScreenRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  PostGradeFirstScreenRemoteDataSource(this._userService, this._supabase);

  @override
  Future<List<ActiveStudentModel>> getEnrolledStudents() async {
    try {
      final instructorId =
          _userService.getUser!.id; //get the current instructor id
      // Build today's date in UTC as YYYY-MM-DD for the comparison in our method.
      final String today = DateTime.now().toDateOnlyStringUtc();
      // Call our custom Postgres RPC that returns enrolled students for the current instructor.
      final response = await _supabase.rpc(
        'get_enrolled_students_for_instructor',
        params: {'instructor_id': instructorId, 'today_date': today},
      );
      print(response);
      if (response == null) return [];
      final rows = response as List<dynamic>;
      //handle the different types of formats the RPC may return
      final students = rows.map<ActiveStudentModel>((row) {
        final Map<String, dynamic> json;
        if (row is String) {
          json = jsonDecode(row) as Map<String, dynamic>;
        } else if (row is Map) {
          json = Map<String, dynamic>.from(row);
        } else {
          json = Map<String, dynamic>.from(row as Map<String, dynamic>);
        }
        return ActiveStudentModel.fromJson(json);
      }).toList();
      return students;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
