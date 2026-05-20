class GradeEntity {
  final String id;
  final String taskId;
  final String studentId;
  final int gradeTask;
  final String statusGrade;
  final String? feedback;
  final DateTime updatedAt;

  const GradeEntity({
    required this.id,
    required this.taskId,
    required this.studentId,
    required this.gradeTask,
    required this.statusGrade,
    this.feedback,
    required this.updatedAt,
  });
}
