import 'package:equatable/equatable.dart';

abstract class CardinfodashboardState extends Equatable {
  const CardinfodashboardState();

  @override
  List<Object?> get props => [];
}

class CardinfodashboardInitialState extends CardinfodashboardState {}
class CardinfodashboardSuccessState extends CardinfodashboardState {}

class CardinfodashboardErrorState extends CardinfodashboardState {
  final String message;
  const CardinfodashboardErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

