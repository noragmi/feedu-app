import 'package:feedu/core/common/models/user_model.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseSignInRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});
}

@LazySingleton(as: BaseSignInRemoteDataSource)
class SignInRemoteDataSource implements BaseSignInRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  SignInRemoteDataSource(this._supabase, this._userService);

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await _supabase.auth.signInWithPassword(
        password: password,
        email: email,
      );
      await _supabase.functions.invoke(
        'roles',
        body: {'userId': authResponse.user!.id, 'roles': 'instructor'},
      ); //run this the first time then remove it once it works
      //invoke the edge function for Fahad's account and pass the same user id in it
      final role = authResponse.user?.appMetadata['role'] as String? ?? '';
      print(authResponse.session!.accessToken);
      final user = UserModel(
        id: authResponse.user!.id,
        email: email,
        role: role,
      );
      _userService.setUser = user;
      return user;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
