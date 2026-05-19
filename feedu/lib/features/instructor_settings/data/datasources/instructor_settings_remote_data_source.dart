import 'package:feedu/core/services/user_service.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseInstructorSettingsRemoteDataSource {
  Future<InstructorModel> getCurrentInstructor();
  Future<InstructorModel> updateInstructor({
    required String firstName,
    required String lastName,
    required String email,
  });
  Future<void> signOut();
}

@LazySingleton(as: BaseInstructorSettingsRemoteDataSource)
class InstructorSettingsRemoteDataSource
    extends BaseInstructorSettingsRemoteDataSource {
  final UserService _userService;
  final SupabaseClient _supabase = Supabase.instance.client;

  InstructorSettingsRemoteDataSource(this._userService);

  @override
  Future<InstructorModel> getCurrentInstructor() async {
    final userId = _userService.getUser?.id ?? _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('No logged-in user found');
    }

    final response = await _supabase
        .from('instructors')
        .select()
        .eq('id', userId)
        .single();

    return InstructorModel.fromJson(response);
  }

  @override
  Future<InstructorModel> updateInstructor({
    required String firstName,
    required String lastName,
    required String email,
  }) async {
    final userId = _userService.getUser?.id ?? _supabase.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('No logged-in user found');
    }

    await _supabase
        .from('instructors')
        .update({
          'first_name': firstName,
          'last_name': lastName,
          'email': email,
        })
        .eq('id', userId);

    return await getCurrentInstructor();
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
