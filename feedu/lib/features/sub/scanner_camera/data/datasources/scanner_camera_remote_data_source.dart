import 'package:feedu/core/services/mobile_scanner_service.dart';
import 'package:injectable/injectable.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/features/sub/scanner_camera/data/models/scanner_camera_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseScannerCameraRemoteDataSource {
  Future<ScannerCameraModel> getScannerCamera();
  MobileScannerController getScannerController();
  Future<void> startScanner();
  Future<void> stopScanner();

  Future<ScannerCameraModel> getValueQRCode({
    required String qrCodeValueScanned,
  });
}


@LazySingleton(as: BaseScannerCameraRemoteDataSource)
class ScannerCameraRemoteDataSource implements BaseScannerCameraRemoteDataSource {
 
  final SupabaseClient _supabase;
   final QrScannerService service;
 

   ScannerCameraRemoteDataSource( this._supabase, {required this.service});

    @override
  Future<ScannerCameraModel> getScannerCamera() async {
    try {
      return ScannerCameraModel(qrCodeValueScanned: '');
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
  

  // here if i whant pass the out side source inside the ui

  @override
  Future<void> startScanner() {
    try {
      return service.start();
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
Future<ScannerCameraModel> getValueQRCode({
  required String qrCodeValueScanned,
}) async {
  try {
    /*
    final currentUser = _supabase.auth.currentUser;

    if (currentUser == null) {
      throw Exception('User not logged in');
    }

    final studentId = currentUser.id;
    */
    final bootcampId = qrCodeValueScanned;

    // is it in the bootcamp or not 
    final existingMember = await _supabase
        .from('bootcamp_members')
        .select()
        .eq('user_id', '35298e6b-d1e1-4e45-b16e-5c68d6515b9a')
        .eq('bootcamp_id', bootcampId)
        .maybeSingle();

    if (existingMember != null) {
      throw Exception('You are already in this bootcamp');
    }

    // is there request exist from this user 
    final existingRequest = await _supabase
        .from('request_messages')
        .select()
        .eq('student_id', '35298e6b-d1e1-4e45-b16e-5c68d6515b9a')
        .eq('bootcamp_id', bootcampId)
        .maybeSingle();

    if (existingRequest != null) {
      throw Exception('You already sent a request for this bootcamp');
    }

    //  Insert request only if not member and no old request
    await _supabase.from('request_messages').insert({
      'student_id': '35298e6b-d1e1-4e45-b16e-5c68d6515b9a',
      'bootcamp_id': bootcampId,
    });

    return ScannerCameraModel(qrCodeValueScanned: bootcampId);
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


  
}
