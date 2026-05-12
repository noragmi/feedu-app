import 'package:flutter/material.dart';

class AvatarCustomWidget extends StatelessWidget {
  const AvatarCustomWidget({super.key, required this.initials, required this.status});
   final String initials;
  final String status;

  @override
  Widget build(BuildContext context) {
  
    final color = status == 'Passed'
        ? const Color(0xffE7F4EF)
        : status == 'In Progress'
            ? const Color(0xffEEEAFE)
            : const Color(0xffFDEEEE);

    final textColor = status == 'Passed'
        ? const Color(0xff178A55)
        : status == 'In Progress'
            ? const Color(0xff4D38F5)
            : const Color(0xffFF3333);

    return CircleAvatar(
      radius: 34,
      backgroundColor: color,
      child: Text(
        initials,
        style: TextStyle(
          color: textColor,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}