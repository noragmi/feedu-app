import 'package:feedu/features/sub/scanner_camera/domain/entities/scanner_camera_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'scanner_camera_model.freezed.dart';
part 'scanner_camera_model.g.dart';

@freezed
abstract class ScannerCameraModel with _$ScannerCameraModel {
  const factory ScannerCameraModel({
     required String qrCodeValueScanned,
    
  }) = _ScannerCameraModel;

  factory ScannerCameraModel.fromJson(Map<String, Object?> json) => _$ScannerCameraModelFromJson(json);
}



extension ScannerCameraModelMapper on ScannerCameraModel {
  ScannerCameraEntity toEntity() {
    return ScannerCameraEntity(qrCodeValueScanned: qrCodeValueScanned);
  }
  }
