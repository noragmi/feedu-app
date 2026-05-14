import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_cubit.dart';

class StudentNotificationsFeatureScreen extends StatelessWidget {
  const StudentNotificationsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<StudentNotificationsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('StudentNotifications Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
