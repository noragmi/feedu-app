import 'package:freezed_annotation/freezed_annotation.dart';
part 'bootcamp_model.freezed.dart';
part 'bootcamp_model.g.dart';

@freezed
abstract class BootcampInfoModel with _$BootcampInfoModel {
  const factory BootcampInfoModel({
    required String id,
    required String name,
  }) = _BootcampInfoModel;

  factory BootcampInfoModel.fromJson(Map<String, Object?> json) =>
      _$BootcampInfoModelFromJson(json);
}