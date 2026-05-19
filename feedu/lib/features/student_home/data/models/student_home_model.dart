import 'package:feedu/features/student_home/domain/entities/student_home_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_home_model.freezed.dart';
part 'student_home_model.g.dart';

@freezed
abstract class StudentHomeModel with _$StudentHomeModel {
  const factory StudentHomeModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _StudentHomeModel;

  factory StudentHomeModel.fromJson(Map<String, Object?> json) => _$StudentHomeModelFromJson(json);
}



extension StudentHomeModelMapper on StudentHomeModel {
  StudentHomeEntity toEntity() {
    return StudentHomeEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
