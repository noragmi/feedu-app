import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:feedu/core/common/models/student_dashboard_model/student_dashboard_model.dart';
import 'package:feedu/core/services/student-dashboard_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseTopLessStudentRemoteDataSource {
  Future<List<StudentDashboardInstructorEntity>> getStudents({
    required String bootcampId,
  });
}

@LazySingleton(as: BaseTopLessStudentRemoteDataSource)
class TopLessStudentRemoteDataSource
    implements BaseTopLessStudentRemoteDataSource {
  final SupabaseClient _supabase;
  final StudentDashboardService _studentDashboardService;

  TopLessStudentRemoteDataSource(
    this._supabase,
    this._studentDashboardService,
  );

  @override
  Future<List<StudentDashboardInstructorEntity>> getStudents({
    required String bootcampId,
  }) async {
    try {
      if (_studentDashboardService.hasData) {
        return _studentDashboardService.students
            .where((student) => student.bootcampId == bootcampId)
            .toList();
      }

      final response = await _supabase
          .from('student_dashboard_view')
          .select()
          .eq('bootcamp_id', bootcampId);

      final students = response
          .map<StudentDashboardInstructorModel>(
            (json) => StudentDashboardInstructorModel.fromJson(json),
          )
          .map((model) => model.toEntity())
          .toList();

      _studentDashboardService.setStudents(students);

      return students;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}



