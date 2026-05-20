import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class MessageBoxWidget extends StatelessWidget {
  const MessageBoxWidget({
    super.key,
    required this.message,
    this.icon,
    this.color,
    this.isError = false,
  });
  final String message;
  final IconData? icon;
  final Color? color;
  final bool isError;
  @override
  Widget build(BuildContext context) {
    final Color resolvedColor = color ?? (isError ? Colors.red : Colors.green);
    final IconData resolvedIcon =
        icon ?? (isError ? Icons.warning : Icons.check_circle);
    return Container(
      padding: EdgeInsets.all(3.sizeSW()),
      decoration: BoxDecoration(
        color: resolvedColor.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(resolvedIcon, color: resolvedColor),
          Gap(8),
          Expanded(
            child: Text(message, style: TextStyle(color: resolvedColor)),
          ),
        ],
      ),
    );
  }
}
