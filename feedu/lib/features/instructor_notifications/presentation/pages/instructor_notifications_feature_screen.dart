import 'package:feedu/features/sub/request_message/presentation/pages/request_message_feature_widget.dart';
import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/empty_data_widget.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_cubit.dart';
import 'package:feedu/features/instructor_notifications/presentation/widgets/instructor_notifications_widget.dart';
import 'package:feedu/features/instructor_notifications/presentation/widgets/notifications_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class InstructorNotificationsFeatureScreen extends StatelessWidget {
  const InstructorNotificationsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = context.read<InstructorNotificationsCubit>();

    // Change to true to show empty state, false to show notifications list
    final bool isEmpty = true;

    return Scaffold(

      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: false,
        content: InstructorNotificationsWidget(),
      ),
      body: Padding(
        padding: EdgeInsets.all(4.w),
        child: isEmpty
            ? Center(
                child: EmptyDataWidget(
                  image: 'assets/images/empty2.png',
                  title: 'No Notifications',
                  subTitle: 'You have no notifications yet',
                ),
              )
            : const NotificationsListWidget(),
      )
    );
  }
}
