import 'package:flutter/material.dart';

class SmallEditButtonWidget extends StatelessWidget {
  const SmallEditButtonWidget({super.key, required this.onPressed});
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(
        "Edit",
        style: TextStyle(color: Colors.grey, fontWeight: .bold),
      ),
      onPressed: onPressed,
      side: BorderSide(color: Colors.grey.shade500, width: 1.5),
    );
  }
}
