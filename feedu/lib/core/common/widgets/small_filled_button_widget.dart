import 'package:flutter/material.dart';

class SmallFilledButtonWidget extends StatelessWidget {
  const SmallFilledButtonWidget({
    super.key,
    required this.buttonLabel,
    required this.isStudent,
    required this.onPressed,
  });
  final String buttonLabel;
  final bool isStudent;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: isStudent ? Color(0xFF5C3DBB) : Color(0xFF0065D0),
      ),
      child: Text(buttonLabel, style: TextStyle(fontWeight: .bold)),
    );
  }
}
