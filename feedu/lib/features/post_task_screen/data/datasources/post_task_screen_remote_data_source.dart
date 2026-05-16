import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/features/post_task_screen/data/models/task_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BasePostTaskScreenRemoteDataSource {
  Future<TaskModel> postTask({
    required String title,
    required String category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  });
}

@LazySingleton(as: BasePostTaskScreenRemoteDataSource)
class PostTaskScreenRemoteDataSource
    implements BasePostTaskScreenRemoteDataSource {
  final SupabaseClient _supabase;

  PostTaskScreenRemoteDataSource(this._supabase);

  @override
  Future<TaskModel> postTask({
    required String title,
    required String category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  }) async {
    try {
      if (!_isGitHubUrl(githubUrl)) {
        throw const FormatException(
          'Invalid URL. Must be a GitHub or GitHub Classroom link.',
        );
      }

      final dataToInsert = {
        'task_title': title,
        'task_category': category,
        'github_link': githubUrl,
        'deadline': deadline.toIso8601String(),
        'description': description,
        'instructor_id': _supabase.auth.currentUser!.id,
      };

      final response = await _supabase
          .from('tasks')
          .insert(dataToInsert)
          .select()
          .single();

      return TaskModel.fromJson(response);
    } catch (error) {
      print("PostTask ERROR: $error");
      throw FailureExceptions.getException(error);
    }
  }

  bool _isGitHubUrl(String url) {
    try {
      final uri = Uri.parse(url.trim());
      if (uri.scheme != 'https') return false;

      final host = uri.host.toLowerCase();
      return host == 'github.com' ||
          host == 'classroom.github.com' ||
          host.endsWith('.github.com');
    } catch (_) {
      return false;
    }
  }
}
