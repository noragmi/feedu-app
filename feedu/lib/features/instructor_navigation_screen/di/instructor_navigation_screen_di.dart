import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_navigation_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initNavigationScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_navigation_screen'],
)
void configureNavigationScreen(GetIt getIt) {
  getIt.initNavigationScreen();
}
