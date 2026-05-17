import 'package:equatable/equatable.dart';

abstract class ScannerCameraState extends Equatable {
  const ScannerCameraState();

  @override
  List<Object?> get props => [];
}

class ScannerCameraInitialState extends ScannerCameraState {}
class ScannerCameraSuccessState extends ScannerCameraState {}

class ScannerCameraErrorState extends ScannerCameraState {
  final String message;
  const ScannerCameraErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

