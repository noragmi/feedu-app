import 'package:flutter/material.dart';

class InstructorNotificationsWidget extends StatelessWidget {
  const InstructorNotificationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Notifications',
      style: Theme.of(
        context,
      ).textTheme.titleLarge!.copyWith(color: Colors.white),
    );
  }
}
