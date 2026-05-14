import 'package:equatable/equatable.dart';

abstract class QrCodeGeneratorState extends Equatable {
  const QrCodeGeneratorState();

  @override
  List<Object?> get props => [];
}
class QrCodeGeneratorLoadingState extends QrCodeGeneratorState {}
class QrCodeGeneratorInitialState extends QrCodeGeneratorState {}
class QrCodeGeneratorSuccessState extends QrCodeGeneratorState {

    final String qrValue;

  const QrCodeGeneratorSuccessState({required this.qrValue});
  
  @override
  List<Object?> get props => [qrValue];

}

class QrCodeGeneratorErrorState extends QrCodeGeneratorState {
  final String message;
  const QrCodeGeneratorErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

