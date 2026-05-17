import 'package:feedu/core/common/models/task_model.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseTaskDetailsRemoteDataSource {
  Future<TaskModel> getTaskDetails({required String taskId});
}

@LazySingleton(as: BaseTaskDetailsRemoteDataSource)
class TaskDetailsRemoteDataSource implements BaseTaskDetailsRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;
  TaskDetailsRemoteDataSource(this._supabase, this._userService);

  @override
  Future<TaskModel> getTaskDetails({required String taskId}) async {
    try {
      final userId = _userService.getUser!.id;
      // Fetch a single task by its ID.
      // Also LEFT JOIN the task_submissions table so we can see all submissions for this task.
      final response = await _supabase
          .from('tasks')
          .select(
            '*, task_submissions!left(status, submission_repo_url, student_id)',
          )
          .eq('id', taskId)
          .single(); //Here we know there is only going to be one task for this id
      final submissions = (response['task_submissions'] as List?)
          ?.where((s) => s['student_id'] == userId)
          .toList();
      //Here we return all the submissions for this single task,
      //then we get the submission for the current signed in student only which is the first one
      final currentStudent = (submissions?.isNotEmpty ?? false)
          ? submissions!.first
          : null;
      // Build a TaskModel from the task data.
      // And inject the user's submission status and repo URL for the final JSON.
      return TaskModel.fromJson({
        ...response,
        'submission_status': currentStudent?['status'],
        'submission_repo_url': currentStudent?['submission_repo_url'],
      });
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
