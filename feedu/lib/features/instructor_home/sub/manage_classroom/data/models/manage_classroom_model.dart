import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/entities/manage_classroom_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'manage_classroom_model.freezed.dart';
part 'manage_classroom_model.g.dart';

@freezed
abstract class ManageClassroomModel with _$ManageClassroomModel {
  const factory ManageClassroomModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _ManageClassroomModel;

  factory ManageClassroomModel.fromJson(Map<String, Object?> json) => _$ManageClassroomModelFromJson(json);
}



extension ManageClassroomModelMapper on ManageClassroomModel {
  ManageClassroomEntity toEntity() {
    return ManageClassroomEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
