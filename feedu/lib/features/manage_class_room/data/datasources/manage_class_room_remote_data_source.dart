import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:feedu/core/services/local_keys_service.dart';
import 'package:feedu/features/manage_class_room/data/models/classroom_model.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/core/errors/network_exceptions.dart';

abstract class BaseManageClassRoomRemoteDataSource {
  Future<List<ClassroomModel>> getClassrooms();
  Future<void> deleteClassroom(String id);
  Future<void> updateClassroom(ClassroomEntity entity);
}

@LazySingleton(as: BaseManageClassRoomRemoteDataSource)
class ManageClassRoomRemoteDataSource
    implements BaseManageClassRoomRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  ManageClassRoomRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<List<ClassroomModel>> getClassrooms() async {
    try {
      final response = await _supabase.from('bootcamps').select();

      return (response as List)
          .map((json) => ClassroomModel.fromJson(json as Map<String, Object?>))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> deleteClassroom(String id) async {
    try {
      await _supabase.from('bootcamps').delete().eq('id', id);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<void> updateClassroom(ClassroomEntity entity) async {
    try {
      await _supabase
          .from('bootcamps')
          .update({
            'name': entity.name,
            'description': entity.description,
            'start_date': entity.startDate.toIso8601String(),
            'end_date': entity.endDate.toIso8601String(),
          })
          .eq('id', entity.id);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
