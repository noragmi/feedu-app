import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/student_notifications/data/models/student_notifications_model.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseStudentNotificationsRemoteDataSource {
  Future<List<StudentNotificationsModel>> getStudentNotifications();
  Future<void> markAsRead(String notificationId);
}

@LazySingleton(as: BaseStudentNotificationsRemoteDataSource)
class StudentNotificationsRemoteDataSource
    implements BaseStudentNotificationsRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  StudentNotificationsRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<List<StudentNotificationsModel>> getStudentNotifications() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final response = await _supabase
          .from('notifications')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => StudentNotificationsModel.fromJson(json))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    try {
      await _supabase
          .from('notifications')
          .update({'is_read': true})
          .eq('id', notificationId);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
