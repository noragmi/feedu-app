import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/data/models/instructor_dashboard_main_screen_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorDashboardMainScreenRemoteDataSource {
  Future<InstructorDashboardMainScreenModel> getInstructorDashboardMainScreen();
}


@LazySingleton(as: BaseInstructorDashboardMainScreenRemoteDataSource)
class InstructorDashboardMainScreenRemoteDataSource implements BaseInstructorDashboardMainScreenRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   InstructorDashboardMainScreenRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<InstructorDashboardMainScreenModel> getInstructorDashboardMainScreen() async {
    try {
      return InstructorDashboardMainScreenModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
