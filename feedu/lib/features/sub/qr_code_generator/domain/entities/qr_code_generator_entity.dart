import 'package:equatable/equatable.dart';

class QrCodeGeneratorEntity extends Equatable {
  final String idClassRoom ;


  const QrCodeGeneratorEntity({
    required this.idClassRoom,

  });

  @override
  List<Object?> get props => [idClassRoom];
}
