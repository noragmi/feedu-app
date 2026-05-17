import 'package:equatable/equatable.dart';

class ScannerCameraEntity extends Equatable {

  final String qrCodeValueScanned;

  const ScannerCameraEntity({

    required this.qrCodeValueScanned,
  });

  @override
  List<Object?> get props => [qrCodeValueScanned];
}
