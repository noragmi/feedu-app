import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'all_tasks_di.config.dart'; 

@InjectableInit(
  initializerName: 'initAllTasks',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/all_tasks'],
)
void configureAllTasks(GetIt getIt) {
  getIt.initAllTasks();
}
