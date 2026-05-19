import 'package:flutter/material.dart';

class CustomInitialCircleAvatarWidget extends StatelessWidget {
  const CustomInitialCircleAvatarWidget({
    super.key,
    required this.initials,
    required this.backgroundColor,
    required this.textColor,
    this.size = 60,
  });
  final String initials;
  final Color backgroundColor;
  final Color textColor;
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize:
              size * 0.4, // Automatically scale the text with the avatar size
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
