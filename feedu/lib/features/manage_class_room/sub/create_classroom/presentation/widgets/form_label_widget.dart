import 'package:flutter/material.dart';

class FormLabelWidget extends StatelessWidget {
  final String text;
  const FormLabelWidget(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }
}
