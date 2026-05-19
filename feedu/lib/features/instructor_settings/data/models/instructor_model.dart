import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'instructor_model.freezed.dart';
part 'instructor_model.g.dart';

@freezed
abstract class InstructorModel with _$InstructorModel {
  const factory InstructorModel({
    required String id,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    required String email,
    @JsonKey(name: 'bootcamp_name') required String bootcampName,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _InstructorModel;

  factory InstructorModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorModelFromJson(json);
}

extension InstructorModelMapper on InstructorModel {
  InstructorEntity toEntity() {
    return InstructorEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      bootcampName: bootcampName,
      createdAt: createdAt,
    );
  }
}
