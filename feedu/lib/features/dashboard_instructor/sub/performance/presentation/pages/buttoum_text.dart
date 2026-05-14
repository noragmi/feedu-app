import 'package:flutter/material.dart';

class BottomText extends StatelessWidget {
  const BottomText({super.key, required this.value, required this.title, required this.color});
  
  final String value;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // the value 
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        // the 
        Text(
          title,
          style:  TextStyle(
            color: Colors.grey,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}