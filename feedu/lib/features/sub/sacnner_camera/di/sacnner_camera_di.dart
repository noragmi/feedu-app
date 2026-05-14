import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'sacnner_camera_di.config.dart'; 

@InjectableInit(
  initializerName: 'initSacnnerCameraSub',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/sub/sacnner_camera'],
)
void configureSacnnerCameraSub(GetIt getIt) {
  getIt.initSacnnerCameraSub();
}
