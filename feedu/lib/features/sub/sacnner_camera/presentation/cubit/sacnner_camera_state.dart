import 'package:equatable/equatable.dart';

abstract class SacnnerCameraState extends Equatable {
  const SacnnerCameraState();

  @override
  List<Object?> get props => [];
}


class SacnnerCameraScanningState extends SacnnerCameraState {}
class SacnnerCameraInitialState extends SacnnerCameraState {}

class SacnnerCameraSuccessState extends SacnnerCameraState {
final String value ;
SacnnerCameraSuccessState({required this.value});
  @override
  List<Object?> get props => [value];
}

class SacnnerCameraErrorState extends SacnnerCameraState {
  final String message;
  const SacnnerCameraErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

