import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'request_message_di.config.dart'; 

@InjectableInit(
  initializerName: 'initRequestMessageSub',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/sub/request_message'],
)
void configureRequestMessageSub(GetIt getIt) {
  getIt.initRequestMessageSub();
}
