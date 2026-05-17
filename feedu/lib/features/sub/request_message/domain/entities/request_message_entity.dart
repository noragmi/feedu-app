import 'package:equatable/equatable.dart';

class RequestMessageEntity extends Equatable {
  final String studentId;
  final String studentFirstName;
  final String studentLastName;
  final String studentNationalId;
  final String bootcampId;
  final String bootcampName;

  const RequestMessageEntity({
    required this.studentId,
    required this.studentFirstName,
    required this.studentLastName,
    required this.studentNationalId,
    required this.bootcampId,
    required this.bootcampName,
  });

  String get studentFullName => '$studentFirstName $studentLastName';

  @override
  List<Object?> get props => [
        studentId,
        studentFirstName,
        studentLastName,
        studentNationalId,
        bootcampId,
        bootcampName,
      ];
}
/**String id,
    @JsonKey(name: 'student_id') required String studentId,
    @JsonKey(name: 'bootcamp_id') required String bootcampId,
    @JsonKey(name: 'bootcamp_name') required String bootcampName, */