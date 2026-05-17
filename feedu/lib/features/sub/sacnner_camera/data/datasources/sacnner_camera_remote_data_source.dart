import 'package:feedu/core/services/mobile_scanner_service.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/sub/sacnner_camera/data/models/sacnner_camera_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseSacnnerCameraRemoteDataSource {
  Future<SacnnerCameraModel> getSacnnerCamera();
  MobileScannerController getScannerController();
  Future<void> startScanner();
  Future<void> stopScanner();

  Future<SacnnerCameraModel> getValueQRCode({
    required String qrCodeValueScanned,
  });
}

@LazySingleton(as: BaseSacnnerCameraRemoteDataSource)
class SacnnerCameraRemoteDataSource
    implements BaseSacnnerCameraRemoteDataSource {
  final SupabaseClient _supabase;
  final QrScannerService service;

  SacnnerCameraRemoteDataSource(this.service, this._supabase);

  // here if i whant pass the out side source inside the ui
  @override
  Future<SacnnerCameraModel> getSacnnerCamera() async {
    try {
      return SacnnerCameraModel(qrCodeValueScanned: '');
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  MobileScannerController getScannerController() {
    try {
      return service.controller;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> startScanner() {
    try {
      return service.start();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> stopScanner() {
    try {
      return service.stop();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  // here pass to the supabase
  // need more search
  @override
  Future<SacnnerCameraModel> getValueQRCode({
    required String qrCodeValueScanned,
  }) async {
    try {
      /*
 final currentUser = _supabase.auth.currentUser;

    if (currentUser == null) {
      throw Exception('User not logged in');
    }*/

      await _supabase.from('request_messages').insert({
        'student_id':
            '35298e6b-d1e1-4e45-b16e-5c68d6515b9a', //currentUser.id  here dana add a service for gitting the id information in the student
        'bootcamp_id': qrCodeValueScanned,
      });

      return SacnnerCameraModel(qrCodeValueScanned: qrCodeValueScanned);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
