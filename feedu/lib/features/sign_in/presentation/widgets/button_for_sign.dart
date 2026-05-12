import 'package:flutter/material.dart';

class ButtonForSign extends StatelessWidget {
  const ButtonForSign({super.key, required this.text, required this.onPressed});
  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff5A35F5),
          foregroundColor: Colors.white,
          elevation: 0,

          padding:  EdgeInsets.symmetric(horizontal: 8),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        onPressed: onPressed,

        child: Text(
          text,
          style:  TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}