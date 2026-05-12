import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'dashboard_instructor_di.config.dart'; 

@InjectableInit(
  initializerName: 'initDashboardInstructor',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/dashboard_instructor'],
)
void configureDashboardInstructor(GetIt getIt) {
  getIt.initDashboardInstructor();
}
