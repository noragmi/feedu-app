import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseSubmitTaskRemoteDataSource {
  Future<void> markAsAccepted(String taskId);
  Future<void> submitRepoUrl({required String taskId, required String repoUrl});
}

@LazySingleton(as: BaseSubmitTaskRemoteDataSource)
class SubmitTaskRemoteDataSource implements BaseSubmitTaskRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  SubmitTaskRemoteDataSource(this._supabase, this._userService);

  @override
  Future<void> markAsAccepted(String taskId) async {
    try {
      final userId = _userService.getUser!.id;
      await _supabase
          .from("task_submissions")
          .upsert(
            {'task_id': taskId, 'student_id': userId, 'status': 'accepted'},
            // If a row already exists with the same (task_id, student_id),
            // then update it instead of inserting a duplicate
            onConflict: 'task_id,student_id',
            // If the row already exists AND the data is identical,
            // ignore the duplicate instead of throwing an error
            ignoreDuplicates: true,
          );
    } catch (error) {
      print("MarkAsAccepted ERROR: $error");
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> submitRepoUrl({
    required String taskId,
    required String repoUrl,
  }) async {
    try {
      final userId = _userService.getUser!.id;

      await _supabase.from("task_submissions").upsert({
        'task_id': taskId,
        'student_id': userId,
        'status': 'submitted',
        'submission_repo_url': repoUrl,
        'submitted_at': DateTime.now().toIso8601String(),
        // If a row already exists with the same (task_id, student_id),
        // then update it instead of inserting a duplicate
      }, onConflict: 'task_id,student_id');
    } catch (error) {
      print("SubmitRepoUrl ERROR: $error");
      throw FailureExceptions.getException(error);
    }
  }
}
