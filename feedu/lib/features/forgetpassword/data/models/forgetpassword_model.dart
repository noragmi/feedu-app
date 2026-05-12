import 'package:feedu/features/forgetpassword/domain/entities/forgetpassword_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'forgetpassword_model.freezed.dart';
part 'forgetpassword_model.g.dart';

@freezed
abstract class ForgetpasswordModel with _$ForgetpasswordModel {
  const factory ForgetpasswordModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _ForgetpasswordModel;

  factory ForgetpasswordModel.fromJson(Map<String, Object?> json) => _$ForgetpasswordModelFromJson(json);
}



extension ForgetpasswordModelMapper on ForgetpasswordModel {
  ForgetpasswordEntity toEntity() {
    return ForgetpasswordEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
