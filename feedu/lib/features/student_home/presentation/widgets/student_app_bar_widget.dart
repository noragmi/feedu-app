import 'package:flutter/material.dart';

class StudentAppBarWidget extends StatelessWidget {
  const StudentAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Colors.white24,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: const Text('Student', style: TextStyle(color: Colors.white)),
        ),
        const Text(
          'Feed U',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
