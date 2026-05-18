import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_model.freezed.dart';
part 'student_model.g.dart';

@freezed
abstract class StudentModel with _$StudentModel {
  const factory StudentModel({
    required String id,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    required String email,
    String? github,
    @JsonKey(name: 'bootcamp_name') required String bootcampName,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _StudentModel;

  factory StudentModel.fromJson(Map<String, dynamic> json) =>
      _$StudentModelFromJson(json);
}

extension StudentModelMapper on StudentModel {
  StudentEntity toEntity() {
    return StudentEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      github: github,
      bootcampName: bootcampName,
      createdAt: createdAt,
    );
  }
}
