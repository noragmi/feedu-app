import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'post_grade_third_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initPostGradeThirdScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/post_grade_third_screen'],
)
void configurePostGradeThirdScreen(GetIt getIt) {
  getIt.initPostGradeThirdScreen();
}
