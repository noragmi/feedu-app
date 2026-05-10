import 'package:feedu/core/extensions/string_extensions.dart';
import 'package:flutter/material.dart';

class IconContainerWidget extends StatelessWidget {
  const IconContainerWidget({
    super.key,
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });
  final String backgroundColor;
  final String iconColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor.toColor(),
        borderRadius: BorderRadius.circular(12),
      ),
      height: 40,
      width: 40,
      child: Icon(icon, color: iconColor.toColor()),
    );
  }
}
