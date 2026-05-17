import 'package:equatable/equatable.dart';

abstract class ScannerCameraState extends Equatable {
  const ScannerCameraState();

  @override
  List<Object?> get props => [];
}
class ScannerCameraScanningState extends ScannerCameraState {}
class ScannerCameraSuccessState extends ScannerCameraState {
  final String value;

  const ScannerCameraSuccessState({required this.value});

  @override
  List<Object?> get props => [value];
}


class SacnnerCameraConfirmState extends ScannerCameraState {
  final String value;

  const SacnnerCameraConfirmState({required this.value});

  @override
  List<Object?> get props => [value];
}

class ScannerCameraConfirmState extends ScannerCameraState {
  final String value;
  const ScannerCameraConfirmState({required this.value});

  @override
  List<Object?> get props => [value];
}

class ScannerCameraInitialState extends ScannerCameraState {}


class ScannerCameraErrorState extends ScannerCameraState {
  final String message;
  const ScannerCameraErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

