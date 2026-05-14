import 'package:feedu/features/student_navigation_screen/domain/entities/student_navigation_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_navigation_screen_model.freezed.dart';
part 'student_navigation_screen_model.g.dart';

@freezed
abstract class StudentNavigationScreenModel with _$StudentNavigationScreenModel {
  const factory StudentNavigationScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _StudentNavigationScreenModel;

  factory StudentNavigationScreenModel.fromJson(Map<String, Object?> json) => _$StudentNavigationScreenModelFromJson(json);
}



extension StudentNavigationScreenModelMapper on StudentNavigationScreenModel {
  StudentNavigationScreenEntity toEntity() {
    return StudentNavigationScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
