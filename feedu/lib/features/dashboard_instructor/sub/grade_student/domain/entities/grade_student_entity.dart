import 'package:equatable/equatable.dart';

class GradeStudentEntity extends Equatable {
 final int id;
  final String status;
  final int grade;
  final String projectName;
  final String type;
  const GradeStudentEntity({
    
   required this.id, required this.status, required this.grade, required this.projectName, required this.type});

  @override
  List<Object?> get props => [status, grade,projectName,type, id];
}
