import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ManageClassRoomAppBarWidget extends StatelessWidget {
  const ManageClassRoomAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      // 'Manage Classrooms' translated.
      'Manage_Classrooms'.tr(),
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    );
  }
}
