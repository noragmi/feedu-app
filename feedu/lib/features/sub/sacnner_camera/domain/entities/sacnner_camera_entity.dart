import 'package:equatable/equatable.dart';

class SacnnerCameraEntity extends Equatable {

  final String qrCodeValueScanned;

  const SacnnerCameraEntity({
  
    required this.qrCodeValueScanned,
  });

  @override
  List<Object?> get props => [qrCodeValueScanned];
}
