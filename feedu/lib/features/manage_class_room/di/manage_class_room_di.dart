import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'manage_class_room_di.config.dart'; 

@InjectableInit(
  initializerName: 'initManageClassRoom',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/manage_class_room'],
)
void configureManageClassRoom(GetIt getIt) {
  getIt.initManageClassRoom();
}
