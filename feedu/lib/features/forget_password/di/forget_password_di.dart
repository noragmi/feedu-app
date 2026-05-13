import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'forget_password_di.config.dart';

@InjectableInit(
  initializerName: 'initForgetPassword',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/forget_password'],
)
void configureForgetPassword(GetIt getIt) {
  getIt.initForgetPassword();
}
