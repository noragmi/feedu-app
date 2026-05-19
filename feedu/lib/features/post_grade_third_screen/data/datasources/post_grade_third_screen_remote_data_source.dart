import 'package:feedu/core/common/models/grade_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BasePostGradeThirdScreenRemoteDataSource {
  Future<GradeModel> submitGrade({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  });
  Future<GradeModel> updateGrade({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  });
}

@LazySingleton(as: BasePostGradeThirdScreenRemoteDataSource)
class PostGradeThirdScreenRemoteDataSource
    implements BasePostGradeThirdScreenRemoteDataSource {
  final SupabaseClient _supabase;

  PostGradeThirdScreenRemoteDataSource(this._supabase);

  @override
  Future<GradeModel> submitGrade({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    try {
      final dataToInsert = {
        'task_id': taskId,
        'student_id': studentId,
        'grade_task': gradeTask,
        'status_grade': statusGrade,
        'feedback': feedback,
        'updated_at': DateTime.now().toIso8601String(),
      };
      final response = await _supabase
          .from('grade')
          .insert(dataToInsert)
          .select()
          .single();

      return GradeModel.fromJson(response);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<GradeModel> updateGrade({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    try {
      final dataToUpdate = {
        'grade_task': gradeTask,
        'status_grade': statusGrade,
        'feedback': feedback,
        'updated_at': DateTime.now().toIso8601String(),
      };
      final response = await _supabase
          .from('grade')
          .update(dataToUpdate)
          .eq('id', gradeId)
          .select()
          .single();
      return GradeModel.fromJson(response);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
