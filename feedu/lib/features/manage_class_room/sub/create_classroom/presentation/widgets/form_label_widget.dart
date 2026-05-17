import 'package:flutter/material.dart';

class FormLabelWidget extends StatelessWidget {
  final String text;
  const FormLabelWidget(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        // Theme-aware label color.
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.85),
      ),
    );
  }
}
