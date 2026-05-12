import 'package:equatable/equatable.dart';

class SkillBreakdownEntity extends Equatable {
   final int id;
  final String title;
  final int percentage;
  final int weeklyChange;
  final bool isUp;

  const SkillBreakdownEntity({
 
   required this.id, required this.title, required this.percentage, required this.weeklyChange, required this.isUp});

  @override
  List<Object?> get props => [title, percentage,weeklyChange,isUp,id];
}
