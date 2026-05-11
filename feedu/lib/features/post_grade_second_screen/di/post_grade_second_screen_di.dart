import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'post_grade_second_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initPostGradeSecondScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/post_grade_second_screen'],
)
void configurePostGradeSecondScreen(GetIt getIt) {
  getIt.initPostGradeSecondScreen();
}
