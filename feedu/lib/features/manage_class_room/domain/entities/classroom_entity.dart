import 'package:equatable/equatable.dart';

class ClassroomEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final DateTime startDate;
  final DateTime endDate;

  const ClassroomEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.startDate,
    required this.endDate,
  });

  bool get isActive {
    final now = DateTime.now();
    return now.isAfter(startDate) && now.isBefore(endDate);
  }

  int get durationWeeks {
    return endDate.difference(startDate).inDays ~/ 7;
  }

  @override
  List<Object?> get props => [id, name, description, startDate, endDate];
}
