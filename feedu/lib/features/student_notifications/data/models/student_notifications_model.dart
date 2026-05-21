import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';

class StudentNotificationsModel {
  final String id;
  final String userId;
  final String title;
  final String body;
  final String type;
  final String? relatedId;
  final bool isRead;
  final DateTime createdAt;

  const StudentNotificationsModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    this.relatedId,
    required this.isRead,
    required this.createdAt,
  });

  factory StudentNotificationsModel.fromJson(Map<String, dynamic> json) {
    return StudentNotificationsModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String,
      relatedId: json['related_id'] as String?,
      isRead: json['is_read'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  StudentNotificationsEntity toEntity() {
    return StudentNotificationsEntity(
      id: id,
      userId: userId,
      title: title,
      body: body,
      type: type,
      relatedId: relatedId,
      isRead: isRead,
      createdAt: createdAt,
    );
  }
}
