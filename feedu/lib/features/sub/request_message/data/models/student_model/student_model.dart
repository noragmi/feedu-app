import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_model.freezed.dart';
part 'student_model.g.dart';

@freezed
abstract class StudentInfoModel with _$StudentInfoModel {
  const factory StudentInfoModel({
    required String id,

    @JsonKey(name: 'first_name')
    required String firstName,

    @JsonKey(name: 'last_name')
    required String lastName,

    @JsonKey(name: 'national_id')
    required String nationalId,
  }) = _StudentInfoModel;

  factory StudentInfoModel.fromJson(Map<String, Object?> json) =>
      _$StudentInfoModelFromJson(json);
}