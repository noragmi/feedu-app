import 'package:flutter/material.dart';

class InstructorAppBarWidget extends StatelessWidget {
  const InstructorAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Colors.white24,
          ),
          height: 26,
          width: 100,
          child: Text(
            "Instructor",
            textAlign: .center,
            style: TextStyle(color: Colors.white),
          ),
        ),
        Text(
          "FeedU",
          textAlign: .center,
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ],
    );
  }
}
