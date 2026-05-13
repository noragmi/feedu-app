import 'package:feedu/features/role_selection/domain/entities/role_selection_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'role_selection_model.freezed.dart';
part 'role_selection_model.g.dart';

@freezed
abstract class RoleSelectionModel with _$RoleSelectionModel {
  const factory RoleSelectionModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _RoleSelectionModel;

  factory RoleSelectionModel.fromJson(Map<String, Object?> json) => _$RoleSelectionModelFromJson(json);
}



extension RoleSelectionModelMapper on RoleSelectionModel {
  RoleSelectionEntity toEntity() {
    return RoleSelectionEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
