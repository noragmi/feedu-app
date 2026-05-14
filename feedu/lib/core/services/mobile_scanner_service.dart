import 'package:injectable/injectable.dart';
import 'package:mobile_scanner/mobile_scanner.dart';


@lazySingleton
class QrScannerService { 
  final  _controller = MobileScannerController( 
   lensType:CameraLensType.any,
    formats: [BarcodeFormat.qrCode],
  //detectionSpeed: DetectionSpeed.noDuplicates,
  );

  MobileScannerController get controller => _controller;

  Future<void> start() async {
    await _controller.start();
  }

  Future<void> stop() async {
    await _controller.stop();
  }


  Future<void> dispose() async {
    await _controller.dispose();
  }
  
}