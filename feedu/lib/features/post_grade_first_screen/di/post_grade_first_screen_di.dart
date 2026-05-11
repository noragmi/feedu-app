import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'post_grade_first_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initPostGradeFirstScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/post_grade_first_screen'],
)
void configurePostGradeFirstScreen(GetIt getIt) {
  getIt.initPostGradeFirstScreen();
}
