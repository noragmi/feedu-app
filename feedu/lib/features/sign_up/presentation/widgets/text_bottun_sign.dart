import 'package:flutter/material.dart';

class TextBottunSign extends StatelessWidget {
  const TextBottunSign({super.key, required this.generalText, required this.textToClick, this.onPressed});
  final String generalText;
  final String textToClick;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(generalText),
        TextButton(
          onPressed: onPressed,
          child: Text(
            textToClick,
            style: TextStyle(
              color: Color(0xff5A35F5),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

  