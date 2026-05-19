import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'cardinfodashboard_di.config.dart'; 

@InjectableInit(
  initializerName: 'initCardinfodashboardSub',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/sub/cardinfodashboard'],
)
void configureCardinfodashboardSub(GetIt getIt) {
  getIt.initCardinfodashboardSub();
}
