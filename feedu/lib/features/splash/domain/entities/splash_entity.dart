import 'package:equatable/equatable.dart';

class SplashEntity extends Equatable {
  final bool isLoggedIn;
  final String role;

  const SplashEntity({required this.isLoggedIn, required this.role});

  @override
  List<Object?> get props => [isLoggedIn, role];
}
