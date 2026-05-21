import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class NotificationTileWidget extends StatelessWidget {
  final InstructorNotificationsEntity notification;
  final VoidCallback? onTap;

  const NotificationTileWidget({
    super.key,
    required this.notification,
    this.onTap,
  });

  IconData _getIcon() {
    switch (notification.type) {
      case 'new_task':
        return Icons.assignment_outlined;
      case 'new_submission':
        return Icons.assignment_turned_in_outlined;
      case 'new_grade':
        return Icons.grade_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _getColor() {
    switch (notification.type) {
      case 'new_task':
        return Colors.blue;
      case 'new_submission':
        return Colors.green;
      case 'new_grade':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _timeAgo() {
    final diff = DateTime.now().difference(notification.createdAt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${notification.createdAt.day}/${notification.createdAt.month}';
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    final isRead = notification.isRead;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              child: Icon(_getIcon(), color: color),
            ),
            Gap(3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: isRead ? FontWeight.w500 : FontWeight.bold,
                    ),
                  ),
                  Gap(0.5.h),
                  Text(
                    notification.body,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  Gap(0.5.h),
                  Text(
                    _timeAgo(),
                    style: TextStyle(
                      fontSize: 9.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            if (!isRead)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
          ],
        ),
      ),
    );
  }
}
