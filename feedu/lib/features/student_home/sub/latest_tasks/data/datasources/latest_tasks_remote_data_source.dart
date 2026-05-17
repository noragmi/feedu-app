import 'package:feedu/core/common/models/task_model.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/data/models/latest_tasks_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseLatestTasksRemoteDataSource {
  Future<List<TaskModel>> getLatestTasks({int limit = 3});
}

@LazySingleton(as: BaseLatestTasksRemoteDataSource)
class LatestTasksRemoteDataSource implements BaseLatestTasksRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  LatestTasksRemoteDataSource(this._supabase, this._userService);

  @override
  Future<List<TaskModel>> getLatestTasks({int limit = 3}) async {
    try {
      final userId = _userService.getUser!.id;
      final response = await _supabase
          .from('tasks')
          .select(
            '*, task_submissions!left(status, submission_repo_url, student_id)',
          )
          //Fetch tasks + LEFT JOIN their related submissions
          //    task_submissions!left(...) means:
          //    "Include all tasks even if they have no submissions"
          //    and return only these fields from task_submissions:
          //    status, submission_repo_url, student_id
          .order('created_at', ascending: false)
          //.   Order tasks from newest to oldest
          .limit(limit);
      // Convert each returned row into a TaskModel
      //Filter submissions to get ONLY the submission
      //    that belongs to the current user
      return (response as List).map((row) {
        final submissions = (row['task_submissions'] as List?)
            ?.where((s) => s['student_id'] == userId)
            .toList();
        //If the user has a submission, take the first one
        final currentStudent = (submissions?.isNotEmpty ?? false)
            ? submissions!.first
            : null;
        //Build the TaskModel and inject the user's submission info
        return TaskModel.fromJson({
          ...row,
          'submission_status': currentStudent?['status'],
          'submission_repo_url': currentStudent?['submission_repo_url'],
        });
      }).toList();
    } catch (error) {
      print("GetLatestTasks ERROR: $error");
      throw FailureExceptions.getException(error);
    }
  }
}
