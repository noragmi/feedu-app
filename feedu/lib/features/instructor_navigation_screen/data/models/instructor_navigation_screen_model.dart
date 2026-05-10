import 'package:feedu/features/instructor_navigation_screen/domain/entities/instructor_navigation_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_navigation_screen_model.freezed.dart';
part 'instructor_navigation_screen_model.g.dart';

@freezed
abstract class NavigationScreenModel with _$NavigationScreenModel {
  const factory NavigationScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _NavigationScreenModel;

  factory NavigationScreenModel.fromJson(Map<String, Object?> json) => _$NavigationScreenModelFromJson(json);
}



extension NavigationScreenModelMapper on NavigationScreenModel {
  NavigationScreenEntity toEntity() {
    return NavigationScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
