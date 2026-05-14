import 'package:feedu/features/sub/qr_code_generator/domain/entities/qr_code_generator_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'qr_code_generator_model.freezed.dart';
part 'qr_code_generator_model.g.dart';
//dart run build_runner build

@freezed
abstract class QrCodeGeneratorModel with _$QrCodeGeneratorModel {
  const factory QrCodeGeneratorModel({
    required String idClassRoom,
   
    
  }) = _QrCodeGeneratorModel;

  factory QrCodeGeneratorModel.fromJson(Map<String, Object?> json) => _$QrCodeGeneratorModelFromJson(json);
}



extension QrCodeGeneratorModelMapper on QrCodeGeneratorModel {
  QrCodeGeneratorEntity toEntity() {
    return QrCodeGeneratorEntity(idClassRoom: idClassRoom);
  }
  }
