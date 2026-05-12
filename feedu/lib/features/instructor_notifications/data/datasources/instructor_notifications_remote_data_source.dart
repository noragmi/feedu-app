import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/instructor_notifications/data/models/instructor_notifications_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseInstructorNotificationsRemoteDataSource {
  Future<InstructorNotificationsModel> getInstructorNotifications();
}


@LazySingleton(as: BaseInstructorNotificationsRemoteDataSource)
class InstructorNotificationsRemoteDataSource implements BaseInstructorNotificationsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   InstructorNotificationsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<InstructorNotificationsModel> getInstructorNotifications() async {
    try {
      return InstructorNotificationsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
