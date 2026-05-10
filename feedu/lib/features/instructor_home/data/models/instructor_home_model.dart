import 'package:feedu/features/instructor_home/domain/entities/instructor_home_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_home_model.freezed.dart';
part 'instructor_home_model.g.dart';

@freezed
abstract class InstructorHomeModel with _$InstructorHomeModel {
  const factory InstructorHomeModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _InstructorHomeModel;

  factory InstructorHomeModel.fromJson(Map<String, Object?> json) => _$InstructorHomeModelFromJson(json);
}



extension InstructorHomeModelMapper on InstructorHomeModel {
  InstructorHomeEntity toEntity() {
    return InstructorHomeEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
