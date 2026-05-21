import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/common/widgets/empty_data_widget.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_cubit.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_state.dart';
import 'package:feedu/features/instructor_notifications/presentation/widgets/instructor_notifications_widget.dart';
import 'package:feedu/features/instructor_notifications/presentation/widgets/notification_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class InstructorNotificationsFeatureScreen extends HookWidget {
  const InstructorNotificationsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstructorNotificationsCubit>();

    // Change to true to show empty state, false to show notifications list
    final bool isEmpty = true;
    useEffect(() {
      cubit.getNotifications();
      return null;
    }, []);

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: false,
        content: const InstructorNotificationsWidget(),
      ),
       
      body: BlocBuilder<InstructorNotificationsCubit,
          InstructorNotificationsState>(
        builder: (context, state) {
          if (state is InstructorNotificationsLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is InstructorNotificationsErrorState) {
            return Center(child: Text('Error: ${state.message}'));
          }

          if (state is InstructorNotificationsSuccessState) {
            if (state.notifications.isEmpty) {
              return Center(
                child: EmptyDataWidget(
                  image: 'assets/images/empty2.png',
                  title: 'No Notifications',
                  subTitle: 'You have no notifications yet',
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.all(4.w),
              child: ListView.separated(
                itemCount: state.notifications.length,
                separatorBuilder: (_, __) => Gap(2.w),
                itemBuilder: (_, index) {
                  final notification = state.notifications[index];
                  return NotificationTileWidget(
                    notification: notification,
                    onTap: () {
                      if (!notification.isRead) {
                        cubit.markAsRead(notification.id);
                      }
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}