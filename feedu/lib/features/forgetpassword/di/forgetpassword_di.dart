import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'forgetpassword_di.config.dart'; 

@InjectableInit(
  initializerName: 'initForgetpassword',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/forgetpassword'],
)
void configureForgetpassword(GetIt getIt) {
  getIt.initForgetpassword();
}
