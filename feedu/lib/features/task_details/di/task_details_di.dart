import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'task_details_di.config.dart'; 

@InjectableInit(
  initializerName: 'initTaskDetails',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/task_details'],
)
void configureTaskDetails(GetIt getIt) {
  getIt.initTaskDetails();
}
