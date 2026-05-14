import 'package:flutter/material.dart';

class ManageClassRoomAppBarWidget extends StatelessWidget {
  const ManageClassRoomAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Manage Classrooms',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    );
  }
}
