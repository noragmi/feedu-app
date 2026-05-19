import 'package:feedu/core/common/widgets/empty_data_widget.dart';
import 'package:feedu/features/instructor_notifications/presentation/widgets/notifications_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_cubit.dart';
import 'package:sizer/sizer.dart';

class StudentNotificationsFeatureScreen extends StatelessWidget {
  const StudentNotificationsFeatureScreen({super.key});
   
  @override
  Widget build(BuildContext context) {
      final _ = context.read<StudentNotificationsCubit>();
   final bool isEmpty = true;
    return Scaffold(
      appBar: AppBar(title: const Text('StudentNotifications Feature Screen')),
      body:    SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: isEmpty
              ? Center(
                  child: EmptyDataWidget(
                    image: 'assets/images/empty2.png',
                    title: 'No Notifications',
                    subTitle: 'You have no notifications yet',
                  ),
                )
              :  NotificationsListWidget(),
        ),
      )
    );
  }
}
