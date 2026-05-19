import 'package:equatable/equatable.dart';

class CreateClassroomEntity extends Equatable {
  final String name;
  final String description;
  final DateTime startDate;
  final DateTime endDate;

  const CreateClassroomEntity({
    required this.name,
    required this.description,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [name, description, startDate, endDate];
}
