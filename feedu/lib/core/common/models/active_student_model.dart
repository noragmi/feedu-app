// lib/features/student_home/data/models/active_student_model.dart
import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'active_student_model.freezed.dart';
part 'active_student_model.g.dart';

@freezed
abstract class ActiveStudentModel with _$ActiveStudentModel {
  const factory ActiveStudentModel({
    required String id,
   @JsonKey(name: 'first_name') required String firstName,
   @JsonKey(name: 'last_name') required String lastName,
    String? email,
    String? github,
  }) = _ActiveStudentModel;
  

  factory ActiveStudentModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveStudentModelFromJson(json);
}

extension ActiveStudentModelMapper on ActiveStudentModel {
  // convert to entity in data layer
  ActiveStudentEntity toEntity() {
    return ActiveStudentEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      github: github,
    );
  }
}
