import 'package:flutter/material.dart';

class CancelButtonWidget extends StatelessWidget {
  const CancelButtonWidget({
    super.key,
    required this.buttonLabel,
    required this.isStudent,
    required this.onPressed,
    this.height = 48,
    this.width = 106,
    this.fontSize = 16,
  });
  final String buttonLabel;
  final bool isStudent;
  final double height;
  final double width;
  final double fontSize;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: isStudent ? Color(0xFF5C3DBB) : Color(0xFF0065D0),
        ),
        fixedSize: Size(width, height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        buttonLabel,
        style: TextStyle(
          fontWeight: .w800,
          fontSize: fontSize,
          color: Color(0xFF0065D0),
        ),
      ),
    );
  }
}
