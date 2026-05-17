import 'package:feedu/features/sub/request_message/data/models/bootcamp_model/bootcamp_model.dart';
import 'package:feedu/features/sub/request_message/data/models/student_model/student_model.dart';
import 'package:feedu/features/sub/request_message/domain/entities/request_message_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'request_message_model.freezed.dart';
part 'request_message_model.g.dart';

@freezed
abstract class RequestMessageModel with _$RequestMessageModel {
  const factory RequestMessageModel({
   @JsonKey(name: 'student_id') required String studentId,
    @JsonKey(name: 'bootcamp_id') required String bootcampId,
    @JsonKey(name: 'students') required StudentInfoModel student,
    @JsonKey(name: 'bootcamps') required BootcampInfoModel bootcamp,
  }) = _RequestMessageModel;

  factory RequestMessageModel.fromJson(Map<String, Object?> json) => _$RequestMessageModelFromJson(json);
}


//flutter pub run build_runner build --delete-conflicting-outputs
extension RequestMessageModelMapper on RequestMessageModel {
  RequestMessageEntity toEntity() {
    return RequestMessageEntity(
      studentId: studentId,
      studentFirstName: student.firstName,
      studentLastName: student.lastName,
      studentNationalId: student.nationalId,
      bootcampId: bootcampId,
      bootcampName: bootcamp.name,
    );
  }
  }
