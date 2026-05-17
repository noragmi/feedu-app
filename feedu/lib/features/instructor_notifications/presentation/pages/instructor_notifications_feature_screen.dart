import 'package:feedu/features/sub/request_message/presentation/pages/request_message_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_cubit.dart';

class InstructorNotificationsFeatureScreen extends StatelessWidget {
  const InstructorNotificationsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<InstructorNotificationsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('InstructorNotifications Feature Screen')),
      body: Column(children: [
        RequestMessageFeatureWidget()
          
        ],
      ),
    );
  }
}
