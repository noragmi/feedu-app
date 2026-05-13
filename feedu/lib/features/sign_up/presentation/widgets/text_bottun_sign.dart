import 'package:flutter/material.dart';

class TextBottunSign extends StatelessWidget {
  const TextBottunSign({
    super.key,
    required this.generalText,
    required this.textToClick,
    this.onPressed,
  });

  final String generalText;
  final String textToClick;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            generalText,
            style:  TextStyle(
              fontSize: 12,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),

        TextButton(
          style: TextButton.styleFrom(
            padding:  EdgeInsets.symmetric(
              horizontal: 4,
              vertical: 0,
            ),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),

          onPressed: onPressed,

          child: Text(
            textToClick,
            style:  TextStyle(
              fontSize: 12,
              color: Color(0xff5A35F5),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}