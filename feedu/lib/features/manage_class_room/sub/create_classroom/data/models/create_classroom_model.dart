import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'create_classroom_model.freezed.dart';
part 'create_classroom_model.g.dart';

@freezed
abstract class CreateClassroomModel with _$CreateClassroomModel {
  const factory CreateClassroomModel({
    
    required String name,
    required String description,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'end_date') required DateTime endDate,
  }) = _CreateClassroomModel;

  factory CreateClassroomModel.fromJson(Map<String, Object?> json) =>
      _$CreateClassroomModelFromJson(json);
}

extension CreateClassroomModelMapper on CreateClassroomModel {
  CreateClassroomEntity toEntity() {
    return CreateClassroomEntity(
      name: name,
      description: description,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
