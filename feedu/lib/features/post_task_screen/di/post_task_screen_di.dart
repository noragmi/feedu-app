import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'post_task_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initPostTaskScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/post_task_screen'],
)
void configurePostTaskScreen(GetIt getIt) {
  getIt.initPostTaskScreen();
}
