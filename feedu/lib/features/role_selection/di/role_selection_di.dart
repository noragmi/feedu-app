import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'role_selection_di.config.dart'; 

@InjectableInit(
  initializerName: 'initRoleSelection',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/role_selection'],
)
void configureRoleSelection(GetIt getIt) {
  getIt.initRoleSelection();
}
