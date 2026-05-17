import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'scanner_camera_di.config.dart'; 

@InjectableInit(
  initializerName: 'initScannerCameraSub',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/sub/scanner_camera'],
)
void configureScannerCameraSub(GetIt getIt) {
  getIt.initScannerCameraSub();
}
