import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'classroom_model.freezed.dart';
part 'classroom_model.g.dart';

@freezed
abstract class ClassroomModel with _$ClassroomModel {
  const factory ClassroomModel({
    required String id,
    required String name,
    required String description,
    @JsonKey(name: 'start_date') required DateTime startDate,
    @JsonKey(name: 'end_date') required DateTime endDate,
  }) = _ClassroomModel;

  factory ClassroomModel.fromJson(Map<String, Object?> json) =>
      _$ClassroomModelFromJson(json);
}

extension ClassroomModelMapper on ClassroomModel {
  ClassroomEntity toEntity() {
    return ClassroomEntity(
      id: id,
      name: name,
      description: description,
      startDate: startDate,
      endDate: endDate,
    );
  }
}