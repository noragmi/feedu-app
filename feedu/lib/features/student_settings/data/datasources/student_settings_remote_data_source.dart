import 'package:feedu/core/services/user_service.dart';
import 'package:feedu/features/student_settings/data/models/student_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseStudentSettingsRemoteDataSource {
  Future<StudentModel> getCurrentStudent();
  Future<StudentModel> updateStudent({
    required String email,
    required String github,
  });
  Future<void> signOut();
}

@LazySingleton(as: BaseStudentSettingsRemoteDataSource)
class StudentSettingsRemoteDataSource
    extends BaseStudentSettingsRemoteDataSource {
  final UserService _userService;
  final SupabaseClient _supabase = Supabase.instance.client;

  StudentSettingsRemoteDataSource(this._userService);

  @override
  Future<StudentModel> getCurrentStudent() async {
    // Try UserService first, fall back to Supabase auth (handles Hot Restart).
    final userId = _userService.getUser?.id ?? _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('No logged-in user found');
    }

    // Step 1: Fetch the student row.
    final studentResponse = await _supabase
        .from('students')
        .select('id, first_name, last_name, email, github, created_at')
        .eq('id', userId)
        .single();

    // Step 2: Find the active bootcamp_members record.
    final memberResponse = await _supabase
        .from('bootcamp_members')
        .select('bootcamp_id')
        .eq('user_id', userId)
        .eq('status', 'active')
        .limit(1)
        .maybeSingle();

    // Step 3: Get the bootcamp name (if active membership exists).
    String bootcampName = 'No Active Bootcamp';
    if (memberResponse != null) {
      final bootcampId = memberResponse['bootcamp_id'];
      final bootcampResponse = await _supabase
          .from('bootcamps')
          .select('name')
          .eq('id', bootcampId)
          .single();
      bootcampName = bootcampResponse['name'] as String;
    }

    final flatJson = {
      'id': studentResponse['id'],
      'first_name': studentResponse['first_name'],
      'last_name': studentResponse['last_name'],
      'email': studentResponse['email'],
      'github': studentResponse['github'],
      'created_at': studentResponse['created_at'],
      'bootcamp_name': bootcampName,
    };

    return StudentModel.fromJson(flatJson);
  }

  @override
  Future<StudentModel> updateStudent({
    required String email,
    required String github,
  }) async {
    final userId = _userService.getUser?.id ?? _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('No logged-in user found');
    }

    // Update only the editable fields in the students table.
    await _supabase
        .from('students')
        .update({'email': email, 'github': github})
        .eq('id', userId);

    // Re-fetch full student data so bootcamp_name stays in sync.
    return await getCurrentStudent();
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
