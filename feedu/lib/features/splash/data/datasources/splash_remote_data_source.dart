import 'package:feedu/core/common/models/user_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:feedu/features/splash/data/models/splash_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseSplashRemoteDataSource {
  Future<SplashModel> checkStatus();
}

@LazySingleton(as: BaseSplashRemoteDataSource)
class SplashRemoteDataSource implements BaseSplashRemoteDataSource {
  final SupabaseClient _supabase;
  final UserService _userService;

  SplashRemoteDataSource(this._supabase, this._userService);

  @override
  Future<SplashModel> checkStatus() async {
    try {
      await _restoreSession();

      final currentUser = _supabase.auth.currentUser;

      if (currentUser == null) {
        return SplashModel(isLoggedIn: false, role: '');
      }

      final role = currentUser.appMetadata['role'] as String? ?? '';

      _userService.setUser = UserModel(
        id: currentUser.id,
        email: currentUser.email ?? '',
        role: role,
      );

      return SplashModel(isLoggedIn: true, role: role);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  Future<void> _restoreSession() async {
    final session = _supabase.auth.currentSession;
    if (session == null) return;

    if (session.isExpired) {
      await _supabase.auth.refreshSession(session.refreshToken!);
    }
  }
}
