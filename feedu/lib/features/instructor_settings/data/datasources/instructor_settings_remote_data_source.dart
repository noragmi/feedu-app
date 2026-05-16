import 'package:feedu/core/services/user_service.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseInstructorSettingsRemoteDataSource {
  Future<InstructorModel> getCurrentInstructor();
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
    final user = _userService.getUser;
    if (user == null) {
      throw Exception('No logged-in user found');
    }

    final response = await _supabase
        .from('instructors')
        .select()
        .eq('id', user.id)
        .single();

    return InstructorModel.fromJson(response);
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
