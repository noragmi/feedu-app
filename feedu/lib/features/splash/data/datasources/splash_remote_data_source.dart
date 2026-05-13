import 'package:feedu/core/services/secure_supabase_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/services/local_keys_service.dart';


abstract class BaseSplashRemoteDataSource {
  Future<bool> checkSessionStatus();
  Future<String?> getUserRole();
}

@LazySingleton(as: BaseSplashRemoteDataSource)
class SplashRemoteDataSource implements BaseSplashRemoteDataSource {
  final LocalKeysService _localKeysService;
  final SecureSupabaseStorage _storage;

  SplashRemoteDataSource(this._localKeysService, this._storage);

  @override
  Future<bool> checkSessionStatus() async {
    final status = await _storage.getItem(key: _localKeysService.isLoggedIn);
    return status == 'true';
  }

  @override
  Future<String?> getUserRole() async {
    return await _storage.getItem(key: _localKeysService.userRole);

  }
}
