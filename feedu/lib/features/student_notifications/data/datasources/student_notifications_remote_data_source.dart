import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_notifications/data/models/student_notifications_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';


abstract class BaseStudentNotificationsRemoteDataSource {
  Future<StudentNotificationsModel> getStudentNotifications();
}


@LazySingleton(as: BaseStudentNotificationsRemoteDataSource)
class StudentNotificationsRemoteDataSource implements BaseStudentNotificationsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   StudentNotificationsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<StudentNotificationsModel> getStudentNotifications() async {
    try {
      return StudentNotificationsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
