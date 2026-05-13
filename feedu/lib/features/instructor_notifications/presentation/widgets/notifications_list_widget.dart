import 'package:feedu/features/instructor_notifications/presentation/widgets/notification_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class NotificationsListWidget extends StatelessWidget {
  const NotificationsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NotificationTileWidget(
          title: 'Nora submitted Meet A Flora',
          subtitle: 'Awaiting review · 1 hour ago',
          icon: Icons.folder_outlined,
          iconColor: Colors.blue,
          isRead: false,
        ),
        Gap(1.h),
        NotificationTileWidget(
          title: 'Join request: Layla Al-Harbi',
          subtitle: '10 min ago',
          icon: Icons.warning_amber_rounded,
          iconColor: Colors.orange,
          isRead: false,
        ),
        Gap(1.h),
        NotificationTileWidget(
          title: 'Khalid performance below 70%',
          subtitle: '2 days ago',
          icon: Icons.warning_amber_rounded,
          iconColor: Colors.orange,
          isRead: true,
        ),
      ],
    );
  }
}