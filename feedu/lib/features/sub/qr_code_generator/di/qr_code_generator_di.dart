import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'qr_code_generator_di.config.dart'; 

@InjectableInit(
  initializerName: 'initQrCodeGeneratorSub',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/sub/qr_code_generator'],
)
void configureQrCodeGeneratorSub(GetIt getIt) {
  getIt.initQrCodeGeneratorSub();
}
