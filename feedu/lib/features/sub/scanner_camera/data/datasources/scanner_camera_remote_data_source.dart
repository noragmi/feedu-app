import 'package:feedu/core/services/mobile_scanner_service.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/sub/scanner_camera/data/models/scanner_camera_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseScannerCameraRemoteDataSource {
  Future<ScannerCameraModel> getScannerCamera();
}


@LazySingleton(as: BaseScannerCameraRemoteDataSource)
class ScannerCameraRemoteDataSource implements BaseScannerCameraRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  // final QrScannerService service;

  
  

   ScannerCameraRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ScannerCameraModel> getScannerCamera() async {
    try {
      return ScannerCameraModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
