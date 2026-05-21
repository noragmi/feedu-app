import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'performance_model.freezed.dart';
part 'performance_model.g.dart';

@freezed
abstract class PerformanceModel with _$PerformanceModel {
  const factory PerformanceModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PerformanceModel;

  factory PerformanceModel.fromJson(Map<String, Object?> json) => _$PerformanceModelFromJson(json);
}


/*
extension PerformanceModelMapper on PerformanceModel {
  PerformanceEntity toEntity() {
    return PerformanceEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }*/
