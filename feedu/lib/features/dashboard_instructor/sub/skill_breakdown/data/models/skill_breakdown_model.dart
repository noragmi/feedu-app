import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'skill_breakdown_model.freezed.dart';
part 'skill_breakdown_model.g.dart';

@freezed
abstract class SkillBreakdownModel with _$SkillBreakdownModel {
  const factory SkillBreakdownModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _SkillBreakdownModel;

  factory SkillBreakdownModel.fromJson(Map<String, Object?> json) => _$SkillBreakdownModelFromJson(json);
}



extension SkillBreakdownModelMapper on SkillBreakdownModel {
  SkillBreakdownEntity toEntity() {
    return SkillBreakdownEntity(id: id, title: '', percentage: id, weeklyChange: id, isUp: true ,);
  }
  }
