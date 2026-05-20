import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class FieldSectionWidget extends StatelessWidget {
  const FieldSectionWidget({
    super.key,
    required this.label,
    this.labelSuffix,
    required this.child,
  });
  final String label;
  final String? labelSuffix;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.black,
            ),
            children: [
              if (labelSuffix != null)
                TextSpan(
                  text: " $labelSuffix",
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ),
        Gap(8),
        child,
      ],
    );
  }
}
