import 'package:flutter/material.dart';

class BootcampTextFieldWidget extends StatelessWidget {
  final String hint;
  final TextEditingController controller;

  const BootcampTextFieldWidget({
    super.key,
    required this.hint,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Theme-aware colors.
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final borderColor = onSurface.withValues(alpha: 0.15);

    return TextField(
      controller: controller,
      // Theme-aware input text color.
      style: TextStyle(color: onSurface),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: onSurface.withValues(alpha: 0.4),
          fontSize: 14,
        ),
        filled: true,
        // Theme-aware fill (darker than the sheet for contrast).
        fillColor: Theme.of(context).scaffoldBackgroundColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0065D0), width: 1.5),
        ),
      ),
    );
  }
}
