import 'package:flutter/material.dart';

class PasswordRulesText extends StatelessWidget {
  const PasswordRulesText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text("""the password have to:
At leas 8 character
At leas have one capital latter
At leas have one number """,style: TextStyle(), textAlign: TextAlign.start, // Centers text horizontally
 // Adds "..." at the end if it overflows
 );
  }
}