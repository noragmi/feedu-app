import 'package:feedu/core/common/models/user_model.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseSignUpRemoteDataSource {
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String firstName, 
    required String lastName, 
    required String nationalId, 
  });
}

@LazySingleton(as: BaseSignUpRemoteDataSource)
class SignUpRemoteDataSource implements BaseSignUpRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  SignUpRemoteDataSource(this._userService, this._supabase);

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName, 
    required String nationalId, 
  }) async {
    try {
      final authResponse = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      final userId = authResponse.user!.id;
      await _supabase.functions.invoke(
        'roles',
        body: {'userId': userId, 'roles': 'student'},
      );
      await _supabase.from('students').insert({
        'id': userId,
        'first_name': firstName,
        'last_name': lastName,
        'national_id': nationalId,
        'email': email,
      });
      final user = UserModel(id: userId, email: email, role: "student");
      _userService.setUser = user;
      return user;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
