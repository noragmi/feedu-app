import 'package:feedu/features/sub/sacnner_camera/domain/entities/sacnner_camera_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'sacnner_camera_model.freezed.dart';
part 'sacnner_camera_model.g.dart';

@freezed
abstract class SacnnerCameraModel with _$SacnnerCameraModel {
  const factory SacnnerCameraModel({
   
    required String qrCodeValueScanned,
    
  }) = _SacnnerCameraModel;

  factory SacnnerCameraModel.fromJson(Map<String, Object?> json) => _$SacnnerCameraModelFromJson(json);
}



extension SacnnerCameraModelMapper on SacnnerCameraModel {
  SacnnerCameraEntity toEntity() {
    return SacnnerCameraEntity(qrCodeValueScanned: qrCodeValueScanned);
  }
  }
